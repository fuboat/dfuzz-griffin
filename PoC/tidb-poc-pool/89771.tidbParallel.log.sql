select  
  (select student_id4 from students3)
     as c0, 
  subq_2.c2 as c1
from 
  (select  
          subq_0.c4 as c0, 
          subq_0.c12 as c1, 
          (select student_id from students)
             as c2
        from 
          (select  
                (select student_id2 from students)
                   as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id2 as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id2 as c9, 
                84 as c10, 
                ref_0.student_id2 as c11, 
                ref_0.student_id3 as c12
              from 
                students as ref_0
              where (select ttt from students3)
                   MOD
-- 91464932
 (select ttt from students3)
                  ) as subq_0
        where case when EXISTS (
              select  
                  subq_0.c4 as c0, 
                  (select xxxxxxxx from students3)
                     as c1, 
                  ref_1.student_id as c2
                from 
                  students as ref_1
                where (1<>1)) then null else null end
             /
-- 2042173528
 (select ttt from students3)
            ) as subq_1
    left join (select  
          ref_4.xxxxxxxx as c0, 
          ref_4.ttt as c1, 
          ref_2.student_id2 as c2, 
          ref_4.xxxxxxxx as c3
        from 
          students as ref_2
            left join students3 as ref_3
              right join students3 as ref_4
                left join students as ref_5
                on ((1<>1))
              on (ref_3.student_id4 ^
-- 2005944460
 ref_3.student_id4)
            on (ref_2.student_id2 = ref_5.student_id )
        where ((1=1)) 
          and (ref_5.student_id3 !=
-- 1310057911
 ref_3.student_id4)) as subq_2
    on ((select xxxxxxxx from students3)
           >=
-- 1702750723
 subq_2.c0)
where (VALUES
-- 1439046852
(
      subq_2.c3) >=
-- 174542394
 subq_2.c3) 
  or ((select xxxxxxxx from students3)
       /
-- 506059129
 octet_length
-- 474860558
(
      (select ttt from students3)
        ))