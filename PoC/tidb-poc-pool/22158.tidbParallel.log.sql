select  
  subq_2.c0 as c0, 
  subq_0.c0 as c1, 
  (select ttt from students3)
     as c2
from 
  (select  
            93 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id2 as c4
          from 
            students as ref_0
          where ref_0.student_id MOD
-- 849857196
 ref_0.student_id) as subq_0
      left join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            48 as c2
          from 
            students as ref_1
          where (select ttt from students3)
               /
-- 1790325783
 (select ttt from students3)
              ) as subq_1
      on (subq_0.c4 MOD
-- 429993781
 (select ttt from students3)
            )
    left join (select  
          ref_2.xxxxxxxx as c0
        from 
          students3 as ref_2
        where ref_2.ttt XOR
-- 2045156839
 ref_2.ttt) as subq_2
    on (subq_2.c0 ||
-- 1414444767
 subq_2.c0)
where case when (subq_2.c0 <>
-- 48081041
 case when ((((subq_2.c0 <>
-- 48081041
 (select ttt from students3)
                      ) 
                  or (subq_2.c0 ^
-- 1853715932
 (select ttt from students3)
                      )) 
                and (((EXISTS (
                      select  
                          subq_2.c0 as c0, 
                          ref_3.ttt as c1, 
                          (select xxxxxxxx from students3)
                             as c2, 
                          subq_0.c3 as c3, 
                          subq_0.c1 as c4, 
                          subq_1.c2 as c5, 
                          subq_2.c0 as c6, 
                          subq_0.c4 as c7, 
                          subq_1.c1 as c8, 
                          ref_3.xxxxxxxx as c9, 
                          subq_0.c2 as c10, 
                          subq_1.c0 as c11, 
                          subq_2.c0 as c12, 
                          (select xxxxxxxx from students3)
                             as c13, 
                          subq_2.c0 as c14, 
                          subq_0.c0 as c15, 
                          subq_1.c0 as c16
                        from 
                          students3 as ref_3
                        where (ref_3.xxxxxxxx is NULL) 
                          and (((ref_3.ttt !=
-- 1156144020
 ref_3.ttt) 
                              or (subq_0.c0 is NULL)) 
                            and ((1<>1))))) 
                    and ((select ttt from students3)
                         |
-- 1555595984
 (select ttt from students3)
                        )) 
                  or (subq_2.c0 is NULL))) 
              or ((1=1))) 
            or ((1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
          ) 
      or ((null ||
-- 613890976
 subq_2.c0) 
        or ((subq_0.c4 >=
-- 185157518
 subq_0.c0) 
          or (subq_2.c0 is not NULL))) then VALUES
-- 1777710648
(
      subq_0.c4) else VALUES
-- 1777710648
(
      subq_0.c4) end
     >=
-- 486083200
 (select student_id from students)
    