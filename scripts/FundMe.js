const hre = require("hardhat");

async function main() {
  console.log("Deploying FundMe contract...");

  const fundMe = await hre.ethers.deployContract("FundMe");

  await fundMe.waitForDeployment();

  console.log(`FundMe deployed to: ${fundMe.target}`);
  
  console.log("Waiting for block confirmations...");
  await fundMe.deploymentTransaction().wait(5);
  await verify(fundMe.target, []);
}

async function verify(contractAddress, args) {
  console.log("Verifying contract...");
  try {
    await hre.run("verify:verify", {
      address: contractAddress,
      constructorArguments: args,
    });
  } catch (e) {
    if (e.message.toLowerCase().includes("already verified")) {
      console.log("Already verified!");
    } else {
      console.log(e);
    }
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});