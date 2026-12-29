CREATE TABLE `check` (
  `check_RegID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_TechID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_Num` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_Time` datetime(6) NOT NULL,
  PRIMARY KEY (`check_RegID`,`check_TechID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `comtech` (
  `comTechNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `comTechItem` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `comTechType` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `comTechExeOff` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `comTechUnitPrice` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`comTechNum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `depmana` (
  `depNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `depName` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `depType` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`depNum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `disposition` (
  `dis_RegID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `dis_TechID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `dis_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `dis_Num` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `dis_Time` datetime(6) NOT NULL,
  PRIMARY KEY (`dis_RegID`,`dis_TechID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `firstpage` (
  `ft_ID` varchar(255) NOT NULL,
  `ft_MainSuit` varchar(255) NOT NULL,
  `ft_PreMedHis` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ft_PreMedHisCureSitu` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ft_PastHis` varchar(255) DEFAULT NULL,
  `ft_IrriHis` varchar(255) DEFAULT NULL,
  `ft_PhyExam` varchar(255) DEFAULT NULL,
  `ft_PreDiag` varchar(255) DEFAULT NULL,
  `ft_ExamSugg` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ft_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `icd` (
  `icd_ID` varchar(255) NOT NULL,
  `icd_Name` varchar(255) NOT NULL,
  `icd_Type` varchar(255) NOT NULL,
  PRIMARY KEY (`icd_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `inspection` (
  `check_RegID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_TechID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_Num` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `check_Time` datetime(6) NOT NULL,
  PRIMARY KEY (`check_RegID`,`check_TechID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `mainmenu` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `medicalrecord` (
  `reg_Patient` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `w` int NOT NULL,
  PRIMARY KEY (`reg_Patient`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `medicine` (
  `med_ID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Spec` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Un` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Manu` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Type` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_UnitPrice` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_Kind` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `med_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`med_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `patient` (
  `patient_ID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `patient_Name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `patient_Sex` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `patient_Age` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `patient_IdNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `patient_DataBirth` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  `patient_Address` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`patient_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `patienticd` (
  `pti_ID` varchar(255) NOT NULL,
  `pti_Time` datetime(6) NOT NULL,
  `pti_ICE` varchar(255) NOT NULL,
  PRIMARY KEY (`pti_ID`,`pti_ICE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `patientmessage` (
  `pm_ID` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `pm_Jieguo` varchar(255) DEFAULT NULL,
  `pm_Yijian` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pm_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `patientreg` (
  `reg_ID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_Patient` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_Depart` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_Type` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_optDoc` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_billNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `reg_Date` datetime(6) NOT NULL,
  `reg_Sn` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`reg_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `premed` (
  `pm_PreID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pm_MedID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pm_Num` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pm_Method` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pm_Frequency` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pm_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`pm_PreID`,`pm_MedID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `prescription` (
  `pre_ID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pre_RegID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pre_Name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pre_State` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `pre_Date` datetime(6) NOT NULL ON UPDATE CURRENT_TIMESTAMP(6),
  `pre_Usage` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`pre_ID`,`pre_RegID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `schedule` (
  `schedule_UepNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `schedule_UserID` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `schedule_Time` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `schedule_Number` int NOT NULL,
  `schedule_Max` int DEFAULT NULL,
  `schedule_LastTime` datetime DEFAULT NULL,
  PRIMARY KEY (`schedule_UepNum`,`schedule_UserID`,`schedule_Time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `submenu` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mid` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `techmana` (
  `techNum` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `techItem` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `techType` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `techExeOff` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `techUnitPrice` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`techNum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

CREATE TABLE `user` (
  `id` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `systype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '鐠囥儳鏁ら幋宄版躬缁崵绮烘稉顓犳畱闊偂鍞ら敍姘鳖吀閻炲棗鎲抽敍灞藉閸欐壆鐡?',
  `hisrank` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '婵″倹鐏夐弰顖氬鞍閻㈢噦绱濋崚娆庣铂閻ㄥ嫯浜寸粔?',
  `depart` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '鎵€灞炵殑绉戝',
  `regtype` varchar(255) DEFAULT NULL COMMENT '如果是门诊医生，他的挂号级别',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;