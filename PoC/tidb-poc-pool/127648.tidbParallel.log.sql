select  
  74 as c0, 
  ref_10.student_id3 as c1, 
  ref_8.student_id2 as c2, 
  CHAR
-- 1426906277
(
    ref_12.student_id4,
    ref_7.student_id) as c3
from 
  (select  
          ref_0.student_id as c0, 
          ref_2.student_id as c1, 
          (select student_id2 from students)
             as c2
        from 
          students as ref_0
            right join students3 as ref_1
              inner join students as ref_2
                left join students3 as ref_3
                on (ref_2.student_id2 >=
-- 1924188039
 ref_3.xxxxxxxx)
              on (ref_1.xxxxxxxx is not NULL)
            on (ref_2.student_id3 is not NULL)
        where (EXISTS (
            select  
                ref_4.student_id as c0, 
                ref_0.student_id2 as c1, 
                ref_1.xxxxxxxx as c2
              from 
                students as ref_4
                  left join students as ref_5
                  on ((ref_4.student_id2 ||
-- 1364260971
 ref_3.xxxxxxxx) 
                      and (ref_1.ttt AND
-- 941731090
 ref_1.ttt))
              where ref_0.student_id is not NULL)) 
          and (ref_3.ttt is not NULL)) as subq_0
    left join students as ref_6
      inner join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id2 <>
-- 53680981
 null)
            inner join students as ref_9
            on (ref_7.student_id3 = ref_9.student_id )
          left join students as ref_10
              left join students as ref_11
              on (ref_10.student_id2 = ref_11.student_id )
            right join students3 as ref_12
            on (null ||
-- 2142294156
 ref_12.xxxxxxxx)
          on ((ref_10.student_id3 is NULL) 
              or (ref_12.xxxxxxxx |
-- 1993727430
 ref_11.student_id2))
        inner join (select  
              ref_15.student_id as c0
            from 
              students3 as ref_13
                  right join students as ref_14
                  on (ref_13.xxxxxxxx >
-- 1066650279
 ref_13.xxxxxxxx)
                inner join students as ref_15
                  inner join students3 as ref_16
                  on ((select ttt from students3)
                         is NULL)
                on (ref_15.student_id2 >
-- 1552546692
 ref_13.ttt)
            where ref_14.student_id3 >
-- 1552546692
 ref_13.ttt) as subq_1
        on (ref_12.ttt <
-- 1948722490
 ref_7.student_id3)
      on ((select student_id from students)
             <
-- 1717311745
 ref_12.xxxxxxxx)
    on (ref_12.ttt /
-- 830045067
 ref_12.xxxxxxxx)
where ref_12.xxxxxxxx !=
-- 1402809479
 VALUES
-- 198482029
(
    ref_10.student_id3)