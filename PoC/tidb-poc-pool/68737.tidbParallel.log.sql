select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_1.student_id as c0
      from 
        students as ref_0
            inner join students as ref_1
              right join students as ref_2
              on ((1=1))
            on (ref_0.student_id3 = ref_2.student_id )
          right join students3 as ref_3
          on (((ref_3.xxxxxxxx |
-- 556655069
 ref_1.student_id3) 
                and ((ref_3.ttt OR
-- 1209464730
 ref_3.xxxxxxxx) 
                  or ((((1<>1)) 
                      and ((1=1))) 
                    or ((((1=1)) 
                        and (((1=1)) 
                          or (((ref_1.student_id MOD
-- 1981451587
 ref_3.ttt) 
                              and (ref_3.xxxxxxxx <>
-- 867769063
 ref_3.xxxxxxxx)) 
                            and (((ref_1.student_id3 /
-- 273683402
 ref_0.student_id) 
                                or (((1=1)) 
                                  and (ref_0.student_id2 >=
-- 537928300
 ref_3.ttt))) 
                              and (ref_3.ttt /
-- 338853646
 ref_3.xxxxxxxx))))) 
                      or (ref_3.ttt %
-- 1049280148
 ref_3.xxxxxxxx))))) 
              and (ref_3.xxxxxxxx <>
-- 867769063
 ref_3.xxxxxxxx))
      where (79 ^
-- 48701790
 ref_0.student_id2) 
        and (ref_3.ttt <>
-- 1245041636
 (select ttt from students3)
            )) as subq_0
where case when subq_0.c0 is not NULL then coalesce(null,
      coalesce(null,
        case when (((subq_0.c0 is NULL) 
                and (((select ttt from students3)
                       <>
-- 1245041636
 (select ttt from students3)
                      ) 
                  or ((1=1)))) 
              and (subq_0.c0 XOR
-- 1355705377
 (select ttt from students3)
                  )) 
            or ((select ttt from students3)
                 &&
-- 180452320
 null) then VALUES
-- 2028091955
(
            subq_0.c0) else VALUES
-- 2028091955
(
            subq_0.c0) end
          )) else coalesce(null,
      coalesce(null,
        case when (((subq_0.c0 is NULL) 
                and (((select ttt from students3)
                       <>
-- 1245041636
 (select ttt from students3)
                      ) 
                  or ((1=1)))) 
              and (subq_0.c0 XOR
-- 1355705377
 (select ttt from students3)
                  )) 
            or ((select ttt from students3)
                 &&
-- 180452320
 null) then VALUES
-- 2028091955
(
            subq_0.c0) else VALUES
-- 2028091955
(
            subq_0.c0) end
          )) end
     /
-- 1469055179
 subq_0.c0