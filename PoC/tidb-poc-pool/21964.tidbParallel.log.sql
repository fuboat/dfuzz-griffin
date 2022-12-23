select  
  ref_7.student_id4 as c0, 
  ref_4.ttt as c1, 
  (select student_id from students)
     as c2, 
  case when case when (ref_0.ttt <>
-- 1665947468
 subq_0.c1) 
          or (ref_0.ttt AND
-- 150517567
 ref_6.student_id3) then ref_6.student_id else ref_6.student_id end
         /
-- 1626276121
 ref_6.student_id2 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c3, 
  ref_4.ttt as c4, 
  4 as c5, 
  ref_6.student_id3 as c6, 
  ref_7.student_id4 as c7, 
  ref_7.student_id4 as c8, 
  ref_6.student_id as c9, 
  (select student_id3 from students)
     as c10, 
  subq_0.c3 as c11, 
  nullif(case when ref_0.student_id4 %
-- 756898537
 nullif(subq_0.c3,
          subq_0.c2) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      ,
    ref_0.xxxxxxxx) as c12, 
  (select student_id3 from students)
     as c13, 
  ref_7.student_id4 as c14, 
  ref_7.ttt as c15, 
  (select xxxxxxxx from students3)
     as c16, 
  ref_6.student_id2 as c17, 
  ref_5.student_id3 as c18, 
  ref_4.ttt as c19, 
  ref_5.student_id3 as c20, 
  ref_4.xxxxxxxx as c21
from 
  students3 as ref_0
      right join (select  
              ref_1.student_id4 as c0, 
              10 as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3, 
              ref_1.xxxxxxxx as c4, 
              ref_1.xxxxxxxx as c5
            from 
              students3 as ref_1
            where EXISTS (
              select  
                  (select ttt from students3)
                     as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id as c2, 
                  ref_1.ttt as c3, 
                  ref_2.student_id3 as c4
                from 
                  students as ref_2
                where EXISTS (
                  select  
                      ref_3.student_id4 as c0, 
                      ref_3.xxxxxxxx as c1
                    from 
                      students3 as ref_3
                    where (ref_1.ttt is NULL) 
                      and ((select ttt from students3)
                           !=
-- 1804289383
 ref_3.ttt)))) as subq_0
        inner join students3 as ref_4
        on (ref_4.xxxxxxxx >=
-- 1277849958
 subq_0.c1)
      on ((subq_0.c2 >
-- 1253207672
 ref_0.xxxxxxxx) 
          or ((1<>1)))
    right join students as ref_5
      right join students as ref_6
        left join students3 as ref_7
        on (ref_7.xxxxxxxx is not NULL)
      on (ref_5.student_id3 MOD
-- 1780172261
 ref_7.xxxxxxxx)
    on (ref_0.xxxxxxxx = ref_7.xxxxxxxx )
where VALUES
-- 1778818446
(
    subq_0.c4) XOR
-- 993967637
 ref_0.student_id4