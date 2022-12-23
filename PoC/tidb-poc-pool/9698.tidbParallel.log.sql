select  
  subq_2.c0 as c0
from 
  (select  
        subq_0.c0 as c0, 
        nullif(subq_1.c1,
          subq_1.c3) as c1, 
        subq_1.c0 as c2, 
        subq_0.c0 as c3, 
        subq_1.c18 as c4, 
        subq_1.c10 as c5, 
        subq_1.c18 as c6
      from 
        (select  
                ref_0.student_id4 as c0, 
                (select xxxxxxxx from students3)
                   as c1
              from 
                students3 as ref_0
              where ((ref_0.student_id4 |
-- 1859031536
 ref_0.xxxxxxxx) 
                  and (ref_0.ttt MOD
-- 400000569
 ref_0.xxxxxxxx)) 
                or (ref_0.ttt XOR
-- 530498338
 ref_0.ttt)) as subq_0
          right join (select  
                ref_1.student_id4 as c0, 
                83 as c1, 
                ref_1.ttt as c2, 
                ref_1.student_id4 as c3, 
                ref_1.student_id4 as c4, 
                ref_1.student_id4 as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_1.xxxxxxxx as c7, 
                ref_1.ttt as c8, 
                ref_1.student_id4 as c9, 
                ref_1.ttt as c10, 
                ref_1.student_id4 as c11, 
                ref_1.student_id4 as c12, 
                ref_1.student_id4 as c13, 
                ref_1.student_id4 as c14, 
                (select student_id3 from students)
                   as c15, 
                ref_1.xxxxxxxx as c16, 
                ref_1.xxxxxxxx as c17, 
                ref_1.ttt as c18, 
                ref_1.student_id4 as c19, 
                67 as c20, 
                ref_1.xxxxxxxx as c21, 
                ref_1.ttt as c22
              from 
                students3 as ref_1
              where EXISTS (
                select  
                    (select xxxxxxxx from students3)
                       as c0
                  from 
                    students3 as ref_2
                  where ((1=1)) 
                    and (((select student_id from students)
                           ||
-- 1215828993
 ref_1.ttt) 
                      and (ref_2.student_id4 &
-- 2053999932
 ref_1.xxxxxxxx)))) as subq_1
          on (subq_0.c1 = subq_1.c6 )
      where subq_1.c9 MOD
-- 1450956042
 subq_1.c2) as subq_2
where (select xxxxxxxx from students3)
     XOR
-- 1899058025
 case when nullif((select xxxxxxxx from students3)
          ,
        case when (select xxxxxxxx from students3)
               &&
-- 352406219
 null then null else null end
          ) ^
-- 1272796157
 subq_2.c4 then case when subq_2.c3 /
-- 76065818
 subq_2.c2 then VALUES
-- 146266066
(
        subq_2.c1) else VALUES
-- 146266066
(
        subq_2.c1) end
       else case when subq_2.c3 /
-- 76065818
 subq_2.c2 then VALUES
-- 146266066
(
        subq_2.c1) else VALUES
-- 146266066
(
        subq_2.c1) end
       end
    