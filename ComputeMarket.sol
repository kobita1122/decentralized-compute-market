// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/**
 * @title ComputeMarket
 * @dev A marketplace for GPU/CPU task outsourcing.
 */
contract ComputeMarket is ReentrancyGuard {
    enum JobStatus { PENDING, ACTIVE, COMPLETED, DISPUTED }

    struct Job {
        address requester;
        address provider;
        uint256 budget;
        bytes32 taskHash;
        bytes32 resultHash;
        JobStatus status;
    }

    IERC20 public immutable token;
    mapping(uint256 => Job) public jobs;
    uint256 public nextJobId;

    event JobCreated(uint256 indexed jobId, address indexed requester, uint256 budget);
    event JobAssigned(uint256 indexed jobId, address indexed provider);
    event JobCompleted(uint256 indexed jobId, bytes32 resultHash);

    constructor(address _token) {
        token = IERC20(_token);
    }

    function postJob(bytes32 _taskHash, uint256 _budget) external {
        token.transferFrom(msg.sender, address(this), _budget);
        
        jobs[nextJobId] = Job({
            requester: msg.sender,
            provider: address(0),
            budget: _budget,
            taskHash: _taskHash,
            resultHash: "",
            status: JobStatus.PENDING
        });

        emit JobCreated(nextJobId++, msg.sender, _budget);
    }

    function acceptJob(uint256 _jobId) external {
        Job storage job = jobs[_jobId];
        require(job.status == JobStatus.PENDING, "Job not available");
        
        job.provider = msg.sender;
        job.status = JobStatus.ACTIVE;
        
        emit JobAssigned(_jobId, msg.sender);
    }

    function submitResult(uint256 _jobId, bytes32 _resultHash) external nonReentrant {
        Job storage job = jobs[_jobId];
        require(msg.sender == job.provider, "Only provider can submit");
        require(job.status == JobStatus.ACTIVE, "Job not active");

        job.resultHash = _resultHash;
        job.status = JobStatus.COMPLETED;

        // In production, an Oracle or ZK-verifier would validate before payout
        token.transfer(job.provider, job.budget);

        emit JobCompleted(_jobId, _resultHash);
    }
}
