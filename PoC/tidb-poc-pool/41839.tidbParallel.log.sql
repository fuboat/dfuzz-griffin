select  
  subq_0.c6 as c0, 
  FLOOR
-- 1769116309
(
    subq_0.c7) as c1, 
  subq_0.c1 as c2, 
  case when (select xxxxxxxx from students3)
         ^
-- 2025270015
 null then subq_0.c4 else subq_0.c4 end
     as c3, 
  nullif(subq_0.c9,
    subq_0.c3) as c4
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_2.student_id2 as c1, 
        ref_0.student_id as c2, 
        ref_2.student_id as c3, 
        nullif(ref_2.student_id3,
          ref_2.student_id3) as c4, 
        case when ref_0.student_id /
-- 1342709943
 ref_1.ttt then ref_2.student_id2 else ref_2.student_id2 end
           as c5, 
        ref_1.ttt as c6, 
        VALUES
-- 714527259
(
          ref_1.student_id4) as c7, 
        ref_0.student_id2 as c8, 
        ref_2.student_id as c9, 
        ref_2.student_id2 as c10
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id2 <=
-- 677013029
 ref_0.student_id2)
          left join students as ref_2
          on (ref_1.ttt >=
-- 1854703690
 ref_1.xxxxxxxx)
      where ref_1.ttt OR
-- 1090778224
 (select xxxxxxxx from students3)
          ) as subq_0
where (case when ((1=1)) 
        and (subq_0.c0 <
-- 788669585
 (select xxxxxxxx from students3)
            ) then case when ((1<>1)) 
          and ((null !=
-- 1023421465
 null) 
            and (subq_0.c7 <
-- 841548634
 subq_0.c6)) then case when (subq_0.c2 <=
-- 677013029
 subq_0.c4) 
            or ((((1=1)) 
                and (((select xxxxxxxx from students3)
                       LIKE
-- 749856158
 subq_0.c0) 
                  or (((select xxxxxxxx from students3)
                         ||
-- 1295059017
 subq_0.c6) 
                    and (subq_0.c4 ^
-- 1948641364
 subq_0.c7)))) 
              and (subq_0.c6 is not NULL)) then null else null end
           else case when (subq_0.c2 <=
-- 677013029
 subq_0.c4) 
            or ((((1=1)) 
                and (((select xxxxxxxx from students3)
                       LIKE
-- 749856158
 subq_0.c0) 
                  or (((select xxxxxxxx from students3)
                         ||
-- 1295059017
 subq_0.c6) 
                    and (subq_0.c4 ^
-- 1948641364
 subq_0.c7)))) 
              and (subq_0.c6 is not NULL)) then null else null end
           end
         else case when ((1<>1)) 
          and ((null !=
-- 1023421465
 null) 
            and (subq_0.c7 <
-- 841548634
 subq_0.c6)) then case when (subq_0.c2 <=
-- 677013029
 subq_0.c4) 
            or ((((1=1)) 
                and (((select xxxxxxxx from students3)
                       LIKE
-- 749856158
 subq_0.c0) 
                  or (((select xxxxxxxx from students3)
                         ||
-- 1295059017
 subq_0.c6) 
                    and (subq_0.c4 ^
-- 1948641364
 subq_0.c7)))) 
              and (subq_0.c6 is not NULL)) then null else null end
           else case when (subq_0.c2 <=
-- 677013029
 subq_0.c4) 
            or ((((1=1)) 
                and (((select xxxxxxxx from students3)
                       LIKE
-- 749856158
 subq_0.c0) 
                  or (((select xxxxxxxx from students3)
                         ||
-- 1295059017
 subq_0.c6) 
                    and (subq_0.c4 ^
-- 1948641364
 subq_0.c7)))) 
              and (subq_0.c6 is not NULL)) then null else null end
           end
         end
       |
-- 1222118486
 null) 
  and (case when subq_0.c3 OR
-- 1960840507
 (select ttt from students3)
           then null else null end
       >
-- 1980955125
 subq_0.c6)