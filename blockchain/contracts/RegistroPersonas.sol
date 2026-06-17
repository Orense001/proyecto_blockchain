// SPDX license Identifier: MIT
// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.28;

contract RegistroPersonas{
    struct Persona {
        bytes32 codigoBiometricoHash;
        bytes32 documentoHash;
        address trabajo;
        uint256 fechaRegistro;
        bool existe;
    }
    mapping (bytes32 => Persona) private personas;

    event PersonaRegistrada(
        bytes32 indexed codigoBiometricoHash,
        bytes32 indexed documentoHash,
        address indexed trabajo
    );

    function registrarPersona(bytes32 codigoBiometricoHash, bytes32 documentoHash)  public {
        require(!personas[codigoBiometricoHash].existe, "El registro ya existe");

        personas[codigoBiometricoHash]=Persona({
            codigoBiometricoHash: codigoBiometricoHash,
            documentoHash: documentoHash,
            trabajo: msg.sender,
            fechaRegistro: block.timestamp,
            existe: true
        });

        emit PersonaRegistrada(codigoBiometricoHash,documentoHash, msg.sender);
    }

    function verificarPersona(bytes32 codigoBiometricoHash, bytes32 documentoHash) public view returns (bool existe, bool documentoCoincide){
        Persona memory persona = personas[codigoBiometricoHash];

        existe = persona.existe;
        documentoCoincide = persona.documentoHash == documentoHash;
    }

    function obtenerPersona(bytes32 codigoBiometricoHash) public view returns (bytes32, bytes32, address, uint256, bool) {
        Persona memory persona = personas[codigoBiometricoHash];
        return (
            persona.codigoBiometricoHash,
            persona.documentoHash,
            persona.trabajo,
            persona.fechaRegistro,
            persona.existe
        );
    }
}