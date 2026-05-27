// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Hash 5617
// Hash 9232
// Hash 3670
// Hash 2725
// Hash 1269
// Hash 4824
// Hash 5172
// Hash 7428
// Hash 8051
// Hash 6864
// Hash 2935
// Hash 6560
// Hash 2752
// Hash 4335
// Hash 6414
// Hash 2973
// Hash 6328
// Hash 9689
// Hash 4172
// Hash 7452
// Hash 5501
// Hash 3304
// Hash 7975
// Hash 8912
// Hash 8253
// Hash 9486
// Hash 3620
// Hash 8460
// Hash 4422
// Hash 6386
// Hash 8594
// Hash 6608
// Hash 4862
// Hash 7184
// Hash 9664
// Hash 7084
// Hash 1029
// Hash 1617
// Hash 7105
// Hash 2445
// Hash 2951
// Hash 3924
// Hash 7501
// Hash 1839
// Hash 3654
// Hash 2062
// Hash 8191
// Hash 3379
// Hash 7568
// Hash 5721
// Hash 7036
// Hash 7559
// Hash 1241
// Hash 5816
// Hash 9493
// Hash 5191
// Hash 3533
// Hash 5883
// Hash 7218
// Hash 1384
// Hash 6721
// Hash 6927
// Hash 3387
// Hash 5276
// Hash 7989
// Hash 3325
// Hash 6596
// Hash 7507
// Hash 7360
// Hash 4985
// Hash 8628
// Hash 8594
// Hash 7647
// Hash 3397
// Hash 9500
// Hash 3006
// Hash 7525
// Hash 5796
// Hash 7794
// Hash 5159
// Hash 2576
// Hash 2884
// Hash 6440
// Hash 2506
// Hash 5759
// Hash 4458
// Hash 7154
// Hash 2611
// Hash 7988
// Hash 1453
// Hash 1495
// Hash 4985
// Hash 3116
// Hash 5933
// Hash 8654
// Hash 1718
// Hash 4833
// Hash 2512
// Hash 3030
// Hash 4086
// Hash 7676
// Hash 3435
// Hash 5436
// Hash 2116
// Hash 2510
// Hash 3307
// Hash 1351
// Hash 8019
// Hash 8682
// Hash 2459
// Hash 7060
// Hash 4559
// Hash 1122
// Hash 4679
// Hash 7059
// Hash 7849
// Hash 5861
// Hash 6902
// Hash 2578
// Hash 3000
// Hash 1918
// Hash 4493
// Hash 8374
// Hash 3205
// Hash 3195
// Hash 8539
// Hash 8561
// Hash 9207
// Hash 6934
// Hash 6835
// Hash 8922
// Hash 1927
// Hash 4671
// Hash 2223
// Hash 1977
// Hash 8059
// Hash 4552
// Hash 3723
// Hash 6430
// Hash 5362
// Hash 2110
// Hash 9971
// Hash 5817
// Hash 2727
// Hash 7590
// Hash 2135
// Hash 7173
// Hash 6353
// Hash 1999
// Hash 8932
// Hash 5246
// Hash 8666
// Hash 5988
// Hash 9108
// Hash 8294
// Hash 4331
// Hash 1497
// Hash 1111
// Hash 8871
// Hash 7597
// Hash 8185
// Hash 9028
// Hash 3150
// Hash 8305
// Hash 5214
// Hash 2047
// Hash 5522
// Hash 2907
// Hash 2552
// Hash 2426
// Hash 1331
// Hash 3094
// Hash 2312
// Hash 6662
// Hash 3249
// Hash 4570
// Hash 9278
// Hash 9900
// Hash 7406
// Hash 1213
// Hash 1703
// Hash 1032
// Hash 1567
// Hash 4434
// Hash 5044
// Hash 9675
// Hash 8066
// Hash 4091
// Hash 9130
// Hash 4350
// Hash 9435
// Hash 6970
// Hash 2489
// Hash 6265
// Hash 3551
// Hash 8994
// Hash 5456
// Hash 1152
// Hash 8640
// Hash 9406
// Hash 8780
// Hash 6038
// Hash 3705
// Hash 4428
// Hash 1315
// Hash 9377
// Hash 1023
// Hash 2677
// Hash 1431
// Hash 9385
// Hash 3613
// Hash 8605