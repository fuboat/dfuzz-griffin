select  
  subq_1.c3 as c0, 
  subq_1.c3 as c1, 
  nullif(subq_1.c0,
    18) as c2, 
  subq_1.c2 as c3
from 
  (select  
        ref_4.student_id as c0, 
        ref_1.student_id3 as c1, 
        (select student_id from students)
           as c2, 
        ref_1.student_id3 as c3
      from 
        students3 as ref_0
            left join students as ref_1
              right join students as ref_2
                right join students as ref_3
                  left join students as ref_4
                  on ((select xxxxxxxx from students3)
                         <
-- 782433444
 null)
                on (ref_2.student_id3 = ref_4.student_id )
              on ((EXISTS (
                    select  
                        ref_4.student_id3 as c0, 
                        ref_3.student_id2 as c1, 
                        ref_3.student_id2 as c2, 
                        ref_3.student_id as c3, 
                        ref_4.student_id3 as c4, 
                        ref_3.student_id3 as c5, 
                        34 as c6, 
                        ref_4.student_id3 as c7, 
                        ref_1.student_id as c8, 
                        ref_4.student_id2 as c9, 
                        ref_4.student_id2 as c10, 
                        ref_2.student_id3 as c11, 
                        ref_2.student_id3 as c12, 
                        ref_4.student_id2 as c13, 
                        ref_1.student_id3 as c14, 
                        ref_1.student_id3 as c15, 
                        ref_4.student_id as c16, 
                        ref_2.student_id as c17, 
                        ref_4.student_id as c18, 
                        ref_1.student_id2 as c19
                      from 
                        students as ref_5
                      where ((select ttt from students3)
                             ^
-- 1348408099
 null) 
                        and (null |
-- 1316988559
 (select xxxxxxxx from students3)
                            ))) 
                  or ((1<>1)))
            on (ref_0.student_id4 = ref_4.student_id )
          left join (select  
                ref_6.student_id4 as c0, 
                ref_7.student_id2 as c1, 
                ref_6.student_id4 as c2
              from 
                students3 as ref_6
                  inner join students as ref_7
                  on (null <=
-- 1466886157
 ref_7.student_id3)
              where (ref_6.xxxxxxxx LIKE
-- 1030397210
 ref_6.xxxxxxxx) 
                and ((ref_6.xxxxxxxx ||
-- 579159539
 ref_6.xxxxxxxx) 
                  or (((1<>1)) 
                    and (ref_7.student_id2 !=
-- 1770016228
 ref_7.student_id)))) as subq_0
          on (((1=1)) 
              and ((1<>1)))
      where (ref_0.ttt %
-- 1835707304
 ref_0.ttt) 
        and (ref_3.student_id3 is NULL)) as subq_1
where case when (1<>1) then nullif((select ttt from students3)
        ,
      STR_TO_DATE
-- 1232458961
(
        subq_1.c0,
        case when EXISTS (
            select  
                subq_1.c1 as c0, 
                77 as c1, 
                ref_8.student_id2 as c2, 
                ref_8.student_id2 as c3, 
                subq_1.c1 as c4, 
                ref_8.student_id as c5, 
                subq_1.c0 as c6, 
                (select xxxxxxxx from students3)
                   as c7, 
                ref_8.student_id as c8, 
                ref_8.student_id2 as c9, 
                subq_1.c3 as c10, 
                ref_8.student_id3 as c11
              from 
                students as ref_8
              where null AND
-- 532934577
 (select ttt from students3)
                  ) then (select ttt from students3)
             else (select ttt from students3)
             end
          )) else nullif((select ttt from students3)
        ,
      STR_TO_DATE
-- 1232458961
(
        subq_1.c0,
        case when EXISTS (
            select  
                subq_1.c1 as c0, 
                77 as c1, 
                ref_8.student_id2 as c2, 
                ref_8.student_id2 as c3, 
                subq_1.c1 as c4, 
                ref_8.student_id as c5, 
                subq_1.c0 as c6, 
                (select xxxxxxxx from students3)
                   as c7, 
                ref_8.student_id as c8, 
                ref_8.student_id2 as c9, 
                subq_1.c3 as c10, 
                ref_8.student_id3 as c11
              from 
                students as ref_8
              where null AND
-- 532934577
 (select ttt from students3)
                  ) then (select ttt from students3)
             else (select ttt from students3)
             end
          )) end
     >
-- 1193023162
 VALUES
-- 507139204
(
    subq_1.c3)