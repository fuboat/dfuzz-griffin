select  
  ref_5.xxxxxxxx as c0
from 
  (select  
          (select student_id2 from students)
             as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_0
            inner join students as ref_1
            on ((((select ttt from students3)
                       <=
-- 1456549611
 ref_1.student_id2) 
                  and (null <>
-- 1469269022
 ref_0.student_id)) 
                or (ref_0.student_id3 !=
-- 2115393921
 null))
        where ref_1.student_id3 is not NULL) as subq_0
    left join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id3 as c1
            from 
              students as ref_2
            where EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  41 as c1
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx /
-- 1316840588
 ref_2.student_id2)) as subq_1
        inner join students as ref_4
        on ((subq_1.c0 is not NULL) 
            and (subq_1.c1 XOR
-- 2137798942
 (select xxxxxxxx from students3)
                ))
      inner join students3 as ref_5
          inner join students3 as ref_6
          on ((ref_6.ttt >=
-- 734673185
 ref_6.ttt) 
              and ((select ttt from students3)
                   is NULL))
        left join students as ref_7
              inner join students as ref_8
              on ((select xxxxxxxx from students3)
                     XOR
-- 2142068427
 (select ttt from students3)
                    )
            left join students3 as ref_9
            on ((((1<>1)) 
                  and (ref_9.xxxxxxxx <=
-- 41453865
 ref_9.xxxxxxxx)) 
                and (ref_7.student_id2 >=
-- 1070196444
 ref_8.student_id3))
          right join students3 as ref_10
          on ((1<>1))
        on (ref_7.student_id2 is not NULL)
      on (ref_10.ttt &
-- 613418791
 subq_1.c0)
    on (ref_6.ttt /
-- 356314592
 (select ttt from students3)
          )
where ((VALUES
-- 929885154
(
        ref_8.student_id2) !=
-- 2115393921
 ref_6.xxxxxxxx) 
    or ((1<>1))) 
  and (ref_10.xxxxxxxx <=
-- 41453865
 ref_9.xxxxxxxx)