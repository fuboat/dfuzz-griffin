select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  case when (case when subq_0.c0 is not NULL then subq_0.c2 else subq_0.c2 end
           !=
-- 1315634022
 subq_0.c2) 
      or (subq_0.c0 /
-- 971899228
 null) then subq_0.c0 else subq_0.c0 end
     as c2
from 
  (select  
        ref_4.student_id as c0, 
        ref_4.student_id3 as c1, 
        ref_8.xxxxxxxx as c2
      from 
        students3 as ref_0
            right join students as ref_1
              left join students3 as ref_2
                  right join students as ref_3
                  on (ref_2.ttt <
-- 352118606
 ref_2.ttt)
                inner join students as ref_4
                on (ref_3.student_id = ref_4.student_id )
              on (ref_1.student_id2 = ref_4.student_id )
            on (ref_2.ttt *
-- 515530019
 ref_2.xxxxxxxx)
          left join students3 as ref_5
            left join students as ref_6
                inner join students as ref_7
                on (null LIKE
-- 328298285
 ref_6.student_id2)
              inner join students3 as ref_8
              on ((ref_8.ttt %
-- 1131176229
 ref_8.student_id4) 
                  and ((select ttt from students3)
                       XOR
-- 1095966189
 ref_8.ttt))
            on (ref_5.student_id4 = ref_6.student_id )
          on ((ref_0.ttt %
-- 1131176229
 61) 
              and (ref_3.student_id /
-- 971899228
 ref_8.ttt))
      where (ref_8.xxxxxxxx ^
-- 410228794
 ref_5.ttt) 
        or (ref_7.student_id2 =
-- 1950955939
 (select xxxxxxxx from students3)
            )) as subq_0
where subq_0.c0 XOR
-- 1251300606
 right
-- 2103359445
(
    VALUES
-- 425380177
(
      subq_0.c1),
    subq_0.c2)