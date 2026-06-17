import { network } from "hardhat";
import { keccak256, stringToHex } from "viem";

const {viem} = await network.create();

console.log ("Desplegando contrato....");

const registroPersonas= await viem.deployContract("RegistroPersonas");

console.log("Contrato desplegado en dirección:", registroPersonas.address);

const codigoPersona = "UTPL-TRABAJO";
const contenidoDocumento = "Persona emitida por UTPL";

const codigoBiometricoHash = keccak256(stringToHex(codigoPersona));
const documentoHash = keccak256(stringToHex(contenidoDocumento));

const tx = await registroPersonas.write.registrarPersona([codigoBiometricoHash, documentoHash]);
console.log("Enviando:", tx)

const resultado = await registroPersonas.read.verificarPersona([codigoBiometricoHash, documentoHash]);
console.log("Resultado de la verificación:  ");
console.log("Existe", resultado[0]);
console.log("Documento coincide", resultado[1]);

const persona = await registroPersonas.read.obtenerPersona([codigoBiometricoHash]);
console.log("Datos en blockchain:");
console.log("Codigo:",persona[0],)
console.log("Documento:",persona[1],)
console.log("Trabajo:",persona[2],)
console.log("Fecha:",persona[3],)
console.log("Codigo:",persona[4]);