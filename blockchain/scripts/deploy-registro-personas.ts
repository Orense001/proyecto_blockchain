import { network } from "hardhat";

const {viem} = await network.create();

console.log ("Desplegando contrato....");

const registroPersonas= await viem.deployContract("RegistroPersonas");

console.log("Contrato desplegado en dirección:", registroPersonas.address);