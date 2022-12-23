select  
  subq_0.c3 as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2, 
  subq_0.c0 as c3, 
  length
-- 1972595928
(
    (select xxxxxxxx from students3)
      ) as c4, 
  subq_0.c3 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7, 
  subq_0.c3 as c8, 
  SUBDATE
-- 2000091752
(
    subq_0.c2,
    subq_0.c4) as c9, 
  subq_0.c1 as c10, 
  subq_0.c3 as c11, 
  subq_0.c0 as c12, 
  subq_0.c4 as c13, 
  subq_0.c4 as c14, 
  subq_0.c2 as c15, 
  subq_0.c1 as c16, 
  subq_0.c2 as c17, 
  (select student_id4 from students3)
     as c18, 
  subq_0.c3 as c19, 
  subq_0.c4 as c20, 
  (select student_id3 from students)
     as c21, 
  subq_0.c4 as c22, 
  HOUR
-- 1352976434
(
    case when (null MOD
-- 643212957
 (select student_id from students)
            ) 
        or (subq_0.c4 <
-- 143772480
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
      ) as c23, 
  subq_0.c4 as c24, 
  subq_0.c0 as c25, 
  subq_0.c2 as c26, 
  subq_0.c4 as c27, 
  subq_0.c2 as c28, 
  subq_0.c1 as c29, 
  subq_0.c1 as c30
from 
  (select  
        ref_7.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        ref_1.student_id3 as c2, 
        ref_6.student_id as c3, 
        ref_3.ttt as c4
      from 
        students as ref_0
              inner join students as ref_1
              on ((select xxxxxxxx from students3)
                     *
-- 1936526797
 (select ttt from students3)
                    )
            right join students as ref_2
            on ((select ttt from students3)
                   =
-- 1394533748
 ref_2.student_id3)
          inner join students3 as ref_3
              inner join students3 as ref_4
                right join students3 as ref_5
                on ((((1=1)) 
                      or (ref_4.student_id4 /
-- 898955126
 ref_5.ttt)) 
                    and ((((ref_4.student_id4 !=
-- 1278893608
 null) 
                          or (ref_5.student_id4 XOR
-- 1893360808
 ref_4.student_id4)) 
                        and ((1=1))) 
                      or (ref_5.ttt <
-- 143772480
 ref_5.student_id4)))
              on (ref_3.xxxxxxxx &
-- 712413306
 ref_4.xxxxxxxx)
            left join students as ref_6
              inner join students as ref_7
              on (ref_7.student_id is NULL)
            on ((1<>1))
          on ((1=1))
      where ref_4.ttt is not NULL) as subq_0
where (nullif(null,
      case when subq_0.c1 is NULL then VALUES
-- 723638217
(
          subq_0.c4) else VALUES
-- 723638217
(
          subq_0.c4) end
        ) *
-- 1240156349
 subq_0.c1) 
  and (nullif((select xxxxxxxx from students3)
        ,
      case when (select xxxxxxxx from students3)
             LIKE
-- 254712913
 subq_0.c2 then case when (select xxxxxxxx from students3)
               OR
-- 313097107
 subq_0.c4 then case when ((subq_0.c3 is NULL) 
                or ((1=1))) 
              and (((1=1)) 
                and (subq_0.c2 OR
-- 1055096860
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ((subq_0.c3 is NULL) 
                or ((1=1))) 
              and (((1=1)) 
                and (subq_0.c2 OR
-- 1055096860
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           else case when (select xxxxxxxx from students3)
               OR
-- 313097107
 subq_0.c4 then case when ((subq_0.c3 is NULL) 
                or ((1=1))) 
              and (((1=1)) 
                and (subq_0.c2 OR
-- 1055096860
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when ((subq_0.c3 is NULL) 
                or ((1=1))) 
              and (((1=1)) 
                and (subq_0.c2 OR
-- 1055096860
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           end
        ) XOR
-- 220723533
 subq_0.c4)