// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Khai báo các tính năng cơ bản của Token ERC20
contract KATHCoin {
    string public name = "KATH coin";      // Tên Token
    string public symbol = "KATH";        // Ký hiệu
    uint8 public decimals = 18;           // Số thập phân tiêu chuẩn
    uint256 public totalSupply;           // Tổng cung

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // Hàm khởi tạo: Người tạo contract sẽ nhận toàn bộ tổng cung ban đầu
    constructor(uint256 _initialSupply) {
        totalSupply = _initialSupply * 10 ** uint256(decimals);
        balanceOf[msg.sender] = totalSupply; // Gửi toàn bộ coin vào ví của bạn
    }

    // Hàm chuyển coin
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[msg.sender] >= _value, "Khong du so du");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // Các hàm phụ trợ duyệt chi tiêu (Approve)
    function approve(address _spender, uint256 _value) public returns (bool success) {
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // Hàm chuyển coin được ủy quyền
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(_value <= balanceOf[_from], "Khong du so du");
        require(_value <= allowance[_from][msg.sender], "Vuot qua han muc cho phep");
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;
        emit Transfer(_from, _to, _value);
        return true;
    }
}