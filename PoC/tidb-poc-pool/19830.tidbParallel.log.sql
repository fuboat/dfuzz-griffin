select  
  nullif(ref_4.ttt,
    subq_0.c8) as c0, 
  ref_3.student_id3 as c1, 
  ref_5.student_id2 as c2
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          (select student_id4 from students3)
             as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7, 
          (select ttt from students3)
             as c8, 
          (select student_id4 from students3)
             as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id3 as c11, 
          ref_0.student_id3 as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id3 as c14
        from 
          students as ref_0
        where ref_0.student_id3 is NULL) as subq_0
    right join (select  
              ref_2.student_id as c0, 
              ref_1.student_id as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_2.student_id3 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id2 as c5
            from 
              students as ref_1
                inner join students as ref_2
                on ((((select ttt from students3)
                           XOR
-- 1900683565
 (select ttt from students3)
                          ) 
                      or ((null <>
-- 2141337759
 (select xxxxxxxx from students3)
                            ) 
                        or (null OR
-- 1255277889
 ref_2.student_id2))) 
                    and (ref_2.student_id2 =
-- 1362664538
 (select xxxxxxxx from students3)
                        ))
            where (select ttt from students3)
                 <
-- 833050679
 (select xxxxxxxx from students3)
                ) as subq_1
        left join students as ref_3
          inner join students3 as ref_4
            left join students as ref_5
            on (ref_4.ttt /
-- 1002395888
 ref_4.xxxxxxxx)
          on (ref_4.ttt >
-- 1082304542
 ref_4.ttt)
        on ((1<>1))
      inner join students3 as ref_6
          left join students as ref_7
          on ((ref_6.student_id4 >=
-- 1896686283
 ref_7.student_id) 
              and ((1=1)))
        inner join (select  
              ref_8.student_id4 as c0, 
              ref_8.xxxxxxxx as c1, 
              ref_8.ttt as c2, 
              73 as c3, 
              ref_8.ttt as c4, 
              ref_8.student_id4 as c5, 
              ref_8.xxxxxxxx as c6, 
              ref_8.xxxxxxxx as c7
            from 
              students3 as ref_8
            where EXISTS (
              select  
                  ref_8.student_id4 as c0, 
                  ref_8.student_id4 as c1
                from 
                  students3 as ref_9
                where ref_8.student_id4 is not NULL)) as subq_2
        on (subq_2.c0 is NULL)
      on ((1=1))
    on (subq_1.c5 AND
-- 933633334
 subq_1.c4)
where subq_2.c1 *
-- 1395085159
 case when ((ref_4.xxxxxxxx XOR
-- 734759393
 ref_6.xxxxxxxx) 
        and (ref_4.xxxxxxxx |
-- 1087103057
 ref_4.xxxxxxxx)) 
      or (subq_0.c8 >=
-- 1842843533
 VALUES
-- 806919108
(
          ref_4.xxxxxxxx)) then ref_6.ttt else ref_6.ttt end
    