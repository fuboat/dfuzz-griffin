select  
  subq_0.c6 as c0
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        ref_1.student_id as c2, 
        ref_1.student_id as c3, 
        ref_0.student_id3 as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id as c6, 
        ref_1.student_id2 as c7, 
        ref_0.student_id3 as c8, 
        ref_1.student_id2 as c9
      from 
        students as ref_0
          left join students as ref_1
          on (((select ttt from students3)
                   !=
-- 1804289383
 null) 
              or (ref_0.student_id3 <>
-- 1856669179
 null))
      where ref_0.student_id3 is not NULL) as subq_0
where least
-- 579166829
(
    subq_0.c0,
    ATAN
-- 646755199
(
      PERIOD_ADD
-- 542090057
(
        (select ttt from students3)
          ,
        case when ((subq_0.c9 XOR
-- 1899058025
 subq_0.c7) 
              or (1 is NULL)) 
            and (((subq_0.c3 =
-- 780821396
 (select xxxxxxxx from students3)
                    ) 
                and (null AND
-- 1473144500
 subq_0.c0)) 
              and ((subq_0.c9 >
-- 105575579
 null) 
                or ((subq_0.c5 <>
-- 1069755936
 60) 
                  and (((1<>1)) 
                    or ((subq_0.c7 ||
-- 1646478179
 null) 
                      or ((subq_0.c0 is NULL) 
                        and ((1=1)))))))) then VALUES
-- 1118520168
(
            subq_0.c8) else VALUES
-- 1118520168
(
            subq_0.c8) end
          ),
      case when null ^
-- 802205057
 subq_0.c6 then case when (subq_0.c2 is not NULL) 
            or (subq_0.c3 %
-- 137806862
 (select xxxxxxxx from students3)
                ) then LOCATE
-- 2063018202
(
            null,
            subq_0.c5) else LOCATE
-- 2063018202
(
            null,
            subq_0.c5) end
           else case when (subq_0.c2 is not NULL) 
            or (subq_0.c3 %
-- 137806862
 (select xxxxxxxx from students3)
                ) then LOCATE
-- 2063018202
(
            null,
            subq_0.c5) else LOCATE
-- 2063018202
(
            null,
            subq_0.c5) end
           end
        )) !=
-- 1365180540
 subq_0.c8