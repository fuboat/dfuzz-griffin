WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0, 
    ref_0.ttt as c1
  from 
    students3 as ref_0
  where ref_0.ttt <>
-- 1217290176
 ref_0.ttt), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    subq_2.c0 as c1, 
    ref_6.ttt as c2, 
    subq_2.c7 as c3, 
    subq_1.c9 as c4, 
    subq_0.c2 as c5, 
    ref_6.xxxxxxxx as c6, 
    ref_6.xxxxxxxx as c7, 
    VALUES
-- 409621559
(
      subq_0.c0) as c8, 
    ref_3.xxxxxxxx as c9, 
    ref_4.student_id3 as c10
  from 
    (select  
            ref_1.xxxxxxxx as c0, 
            ref_2.student_id2 as c1, 
            ref_1.student_id4 as c2, 
            ref_1.ttt as c3
          from 
            students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
          where ref_1.student_id4 is not NULL) as subq_0
      inner join students3 as ref_3
              right join students as ref_4
                inner join students3 as ref_5
                on ((1<>1))
              on (ref_3.student_id4 |
-- 14519532
 ref_3.student_id4)
            left join students3 as ref_6
            on ((select ttt from students3)
                   <>
-- 1578874427
 ref_5.xxxxxxxx)
          right join (select  
                ref_7.student_id2 as c0, 
                ref_7.student_id2 as c1, 
                ref_7.student_id3 as c2, 
                ref_7.student_id as c3, 
                ref_7.student_id3 as c4, 
                ref_7.student_id as c5, 
                ref_7.student_id3 as c6, 
                ref_7.student_id as c7, 
                ref_7.student_id3 as c8, 
                ref_7.student_id2 as c9, 
                ref_7.student_id3 as c10
              from 
                students as ref_7
              where (select xxxxxxxx from students3)
                   |
-- 1964262198
 null) as subq_1
          on (ref_3.student_id4 is NULL)
        left join (select  
                ref_8.ttt as c0, 
                14 as c1, 
                ref_8.student_id4 as c2, 
                ref_8.xxxxxxxx as c3, 
                ref_8.ttt as c4, 
                ref_8.student_id4 as c5, 
                ref_8.xxxxxxxx as c6, 
                (select student_id from students)
                   as c7, 
                ref_8.xxxxxxxx as c8
              from 
                students3 as ref_8
              where ((ref_8.student_id4 ^
-- 912332231
 ref_8.ttt) 
                  or (ref_8.ttt /
-- 1651232027
 ref_8.xxxxxxxx)) 
                and (ref_8.student_id4 is NULL)) as subq_2
          inner join students as ref_9
            right join students3 as ref_10
            on (((ref_10.xxxxxxxx XOR
-- 718523539
 (select ttt from students3)
                      ) 
                  or (ref_10.xxxxxxxx |
-- 239868731
 ref_10.ttt)) 
                or ((select student_id4 from students3)
                     MOD
-- 1684062223
 ref_10.ttt))
          on (subq_2.c3 is not NULL)
        on (ref_5.student_id4 = subq_2.c1 )
      on (subq_2.c4 %
-- 695627551
 subq_2.c2)
  where ref_10.student_id4 is not NULL)
select  
    ref_12.student_id3 as c0, 
    ref_11.student_id as c1, 
    ref_12.student_id2 as c2, 
    ref_12.student_id3 as c3, 
    ref_12.student_id3 as c4, 
    (select student_id2 from students)
       as c5, 
    ref_12.student_id as c6, 
    case when (EXISTS (
          select  
              ref_13.c7 as c0, 
              ref_11.student_id3 as c1, 
              ref_13.c3 as c2
            from 
              jennifer_1 as ref_13
            where ref_13.c1 &
-- 76556243
 ref_13.c8)) 
        and (null ^
-- 1853715932
 null) then ref_12.student_id3 else ref_12.student_id3 end
       as c7, 
    ref_12.student_id3 as c8
  from 
    students as ref_11
      right join students as ref_12
      on (ref_11.student_id2 = ref_12.student_id )
  where (concat_ws
-- 1033251403
(
        null,
        (select ttt from students3)
          ) LIKE
-- 1923951713
 ref_11.student_id3) 
    and (null <>
-- 1217290176
 (select ttt from students3)
        )
