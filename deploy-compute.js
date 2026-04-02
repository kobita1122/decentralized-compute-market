const hre = require("hardhat");

async function main() {
  const TOKEN_ADDR = "0x..."; // Utility token for the compute network
  
  const Market = await hre.ethers.getContractFactory("ComputeMarket");
  const market = await Market.deploy(TOKEN_ADDR);

  await market.waitForDeployment();
  console.log("Compute Marketplace deployed to:", await market.getAddress());

  // Example: Posting an AI training task
  const taskHash = hre.ethers.id("TRAIN_LLM_MODEL_V1");
  const budget = hre.ethers.parseEther("500");
  
  await market.postJob(taskHash, budget);
  console.log("AI Training job posted to the network.");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
