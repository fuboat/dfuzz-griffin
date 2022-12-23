select  
  ref_6.student_id3 as c0
from 
  (select  
          subq_0.c0 as c0, 
          38 as c1, 
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_1.ttt as c1, 
                  ref_1.xxxxxxxx as c2
                from 
                  students3 as ref_1
                where subq_0.c0 OR
-- 432519634
 subq_0.c0) then 20 else 20 end
             as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5
        from 
          (select  
                (select student_id2 from students)
                   as c0
              from 
                students3 as ref_0
              where (ref_0.ttt ^
-- 1620088328
 ref_0.ttt) 
                and ((1=1))) as subq_0
        where ((select ttt from students3)
               |
-- 1831926596
 (select xxxxxxxx from students3)
              ) 
          or ((((EXISTS (
                  select  
                      ref_2.student_id4 as c0, 
                      ref_2.xxxxxxxx as c1, 
                      ref_2.ttt as c2
                    from 
                      students3 as ref_2
                    where (subq_0.c0 is not NULL) 
                      and (subq_0.c0 is NULL))) 
                and (((select xxxxxxxx from students3)
                       /
-- 2041268904
 null) 
                  or (((select xxxxxxxx from students3)
                         /
-- 2041268904
 (select ttt from students3)
                        ) 
                    or ((select xxxxxxxx from students3)
                         /
-- 1753436767
 (select student_id4 from students3)
                        )))) 
              or ((select ttt from students3)
                   ^
-- 1183649498
 subq_0.c0)) 
            or (null %
-- 144528310
 subq_0.c0))) as subq_1
    left join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id3 as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id3 as c3, 
            7 as c4, 
            ref_3.student_id2 as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id as c7, 
            (select student_id from students)
               as c8, 
            ref_3.student_id2 as c9
          from 
            students as ref_3
          where null LIKE
-- 1180729731
 ref_3.student_id3) as subq_2
      left join students3 as ref_4
        left join students as ref_5
              left join students as ref_6
              on (null *
-- 1322924705
 (select student_id4 from students3)
                    )
            left join students as ref_7
            on (((select ttt from students3)
                     >=
-- 1114764179
 ref_6.student_id2) 
                or (((null >
-- 950119927
 (select ttt from students3)
                        ) 
                    or (ref_7.student_id3 XOR
-- 820613603
 ref_7.student_id3)) 
                  and (ref_6.student_id OR
-- 432519634
 ref_6.student_id2)))
          left join students3 as ref_8
          on (ref_6.student_id3 = ref_8.student_id4 )
        on (ref_4.ttt &&
-- 516637418
 46)
      on ((1=1))
    on ((select xxxxxxxx from students3)
           %
-- 597548411
 ref_4.xxxxxxxx)
where (ref_8.ttt |
-- 960612463
 ref_4.ttt) 
  and (15 &&
-- 1932085794
 ref_4.ttt)