select  
  nullif(subq_1.c1,
    coalesce(subq_1.c1,
      subq_1.c1)) as c0, 
  subq_1.c1 as c1, 
  subq_1.c1 as c2, 
  coalesce(case when (select ttt from students3)
           >=
-- 950390868
 subq_1.c0 then subq_1.c1 else subq_1.c1 end
      ,
    (select student_id from students)
      ) as c3, 
  case when subq_1.c0 is not NULL then subq_1.c0 else subq_1.c0 end
     as c4, 
  case when (select xxxxxxxx from students3)
         <=
-- 2113903881
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
     as c5, 
  case when subq_1.c0 is NULL then subq_1.c0 else subq_1.c0 end
     as c6, 
  subq_1.c0 as c7, 
  subq_1.c1 as c8, 
  subq_1.c1 as c9, 
  subq_1.c1 as c10, 
  subq_1.c0 as c11, 
  subq_1.c1 as c12, 
  subq_1.c1 as c13
from 
  (select  
        subq_0.c12 as c0, 
        subq_0.c6 as c1
      from 
        students3 as ref_0
                inner join students3 as ref_1
                on ((ref_1.student_id4 XOR
-- 1152645729
 ref_1.ttt) 
                    or ((ref_0.student_id4 MOD
-- 1186631626
 ref_1.ttt) 
                      and (ref_0.ttt %
-- 608413784
 ref_1.xxxxxxxx)))
              left join students as ref_2
                left join students3 as ref_3
                on (ref_3.ttt >
-- 446340713
 null)
              on (ref_3.ttt XOR
-- 2037770478
 ref_0.xxxxxxxx)
            right join students3 as ref_4
            on (ref_4.student_id4 <=
-- 1238433452
 ref_4.xxxxxxxx)
          inner join (select  
                ref_5.student_id3 as c0, 
                51 as c1, 
                ref_5.student_id2 as c2, 
                ref_5.student_id2 as c3, 
                ref_5.student_id3 as c4, 
                ref_5.student_id3 as c5, 
                ref_5.student_id2 as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id2 as c8, 
                ref_5.student_id as c9, 
                ref_5.student_id as c10, 
                ref_5.student_id as c11, 
                ref_5.student_id2 as c12, 
                ref_5.student_id3 as c13, 
                ref_5.student_id2 as c14, 
                ref_5.student_id3 as c15, 
                ref_5.student_id as c16, 
                ref_5.student_id3 as c17, 
                ref_5.student_id3 as c18, 
                ref_5.student_id2 as c19
              from 
                students as ref_5
              where (select ttt from students3)
                   *
-- 1409959708
 ref_5.student_id2) as subq_0
          on (ref_2.student_id3 = subq_0.c0 )
      where subq_0.c4 is NULL) as subq_1
where coalesce(case when (1<>1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    VALUES
-- 30817357
(
      subq_1.c1)) !=
-- 2145174067
 BIT_LENGTH
-- 592456289
(
    case when (11 /
-- 1789366143
 subq_1.c1) 
        or (least
-- 2021912843
(
            null,
            (select student_id from students)
              ) is not NULL) then null else null end
      )