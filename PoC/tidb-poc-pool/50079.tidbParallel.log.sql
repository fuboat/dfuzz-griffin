WITH 
jennifer_0 AS (select  
    ref_1.ttt as c0, 
    ref_1.student_id4 as c1, 
    ref_1.xxxxxxxx as c2, 
    (select ttt from students3)
       as c3, 
    ref_0.ttt as c4
  from 
    students3 as ref_0
      right join students3 as ref_1
      on (ref_1.xxxxxxxx MOD
-- 1671124114
 ref_0.ttt)
  where (select student_id2 from students)
       is not NULL), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    ref_5.student_id3 as c1
  from 
    (select  
            ref_3.student_id as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3, 
            ref_3.student_id2 as c4, 
            (select ttt from students3)
               as c5, 
            ref_2.student_id as c6, 
            ref_3.student_id3 as c7, 
            ref_3.student_id2 as c8, 
            ref_3.student_id2 as c9, 
            ref_3.student_id2 as c10, 
            (select student_id3 from students)
               as c11, 
            ref_3.student_id2 as c12, 
            ref_3.student_id as c13, 
            ref_3.student_id3 as c14, 
            ref_3.student_id3 as c15
          from 
            students as ref_2
              left join students as ref_3
              on ((1<>1))
          where ref_2.student_id2 LIKE
-- 1712266541
 null) as subq_0
      left join students as ref_4
        inner join students as ref_5
        on (ref_4.student_id3 = ref_5.student_id )
      on (EXISTS (
          select  
              subq_0.c13 as c0, 
              subq_0.c6 as c1
            from 
              students as ref_6
                left join students3 as ref_7
                on (ref_6.student_id = ref_7.student_id4 )
            where ref_7.ttt AND
-- 51357863
 ref_7.ttt))
  where subq_0.c12 <
-- 677013029
 case when subq_0.c12 !=
-- 1042137798
 subq_0.c5 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )
select  
    ref_8.c1 as c0, 
    subq_2.c11 as c1
  from 
    jennifer_1 as ref_8
        right join (select  
              ref_9.student_id4 as c0
            from 
              students3 as ref_9
            where (ref_9.xxxxxxxx AND
-- 698498295
 ref_9.student_id4) 
              or (ref_9.xxxxxxxx &
-- 527083155
 (select ttt from students3)
                  )) as subq_1
        on (ref_8.c0 = subq_1.c0 )
      left join (select  
            ref_10.c0 as c0, 
            ref_10.c0 as c1, 
            ref_10.c0 as c2, 
            ref_10.c0 as c3, 
            (select ttt from students3)
               as c4, 
            ref_10.c1 as c5, 
            (select student_id3 from students)
               as c6, 
            ref_10.c1 as c7, 
            ref_10.c1 as c8, 
            ref_10.c0 as c9, 
            ref_10.c1 as c10, 
            ref_10.c0 as c11
          from 
            jennifer_1 as ref_10
          where ref_10.c1 OR
-- 562823723
 null) as subq_2
      on (DEGREES
-- 1029419588
(
            subq_2.c4) =
-- 249322792
 subq_2.c7)
  where coalesce(ref_8.c1,
      subq_2.c1) &&
-- 1860996496
 VALUES
-- 698778155
(
      subq_2.c0)
