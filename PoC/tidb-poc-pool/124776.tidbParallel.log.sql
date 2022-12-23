WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0
  from 
    (select  
          ref_3.student_id3 as c0, 
          ref_4.ttt as c1
        from 
          students as ref_0
            right join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id3 = ref_2.student_id4 )
              right join students as ref_3
                left join students3 as ref_4
                on (ref_3.student_id /
-- 1605908235
 ref_3.student_id3)
              on ((ref_2.ttt &&
-- 1892066601
 ref_2.ttt) 
                  or (ref_3.student_id3 is NULL))
            on (40 is NULL)
        where ref_2.xxxxxxxx ^
-- 452456682
 ref_2.ttt) as subq_0
  where (subq_0.c0 is not NULL) 
    or ((((((select xxxxxxxx from students3)
                 <
-- 502278611
 subq_0.c0) 
            or (subq_0.c0 is not NULL)) 
          and (null <
-- 654887343
 null)) 
        or (subq_0.c0 OR
-- 1857756970
 subq_0.c1)) 
      and (subq_0.c0 is NULL))), 

jennifer_1 AS (select  
    80 as c0, 
    nullif(ref_6.student_id2,
      ref_6.student_id) as c1, 
    ref_6.student_id2 as c2, 
    ref_5.student_id2 as c3, 
    ref_6.student_id as c4, 
    ref_5.student_id as c5, 
    ref_6.student_id as c6, 
    ref_5.student_id as c7, 
    ref_5.student_id2 as c8, 
    ref_6.student_id3 as c9, 
    case when (select xxxxxxxx from students3)
           *
-- 2142757034
 ref_5.student_id2 then ref_6.student_id else ref_6.student_id end
       as c10, 
    ref_5.student_id2 as c11, 
    ref_5.student_id3 as c12, 
    ref_6.student_id as c13, 
    ref_6.student_id3 as c14
  from 
    students as ref_5
      right join students as ref_6
      on (((ref_6.student_id |
-- 1931513970
 null) 
            or (EXISTS (
              select  
                  ref_6.student_id2 as c0, 
                  ref_7.student_id2 as c1, 
                  ref_5.student_id as c2, 
                  ref_6.student_id2 as c3, 
                  ref_7.student_id as c4
                from 
                  students as ref_7
                where ref_6.student_id is not NULL))) 
          and ((select ttt from students3)
               LIKE
-- 1186090428
 ref_6.student_id3))
  where null OR
-- 696947386
 null)
select  
    subq_1.c4 as c0, 
    subq_2.c4 as c1
  from 
    (select  
            ref_8.c8 as c0, 
            ref_8.c1 as c1, 
            ref_8.c9 as c2, 
            ref_8.c14 as c3, 
            ref_8.c5 as c4, 
            (select student_id2 from students)
               as c5, 
            ref_8.c6 as c6, 
            ref_8.c9 as c7
          from 
            jennifer_1 as ref_8
          where ref_8.c14 =
-- 260401255
 null) as subq_1
      inner join (select  
            ref_10.student_id2 as c0, 
            ref_9.ttt as c1, 
            ref_10.student_id3 as c2, 
            ref_10.student_id3 as c3, 
            ref_10.student_id2 as c4, 
            ref_9.ttt as c5, 
            ref_10.student_id3 as c6, 
            ref_10.student_id as c7
          from 
            students3 as ref_9
              right join students as ref_10
              on (ref_9.xxxxxxxx =
-- 619054081
 ref_9.xxxxxxxx)
          where ref_10.student_id3 >=
-- 1266235189
 ref_10.student_id2) as subq_2
      on ((1=1))
  where YEARWEEK
-- 615073828
(
      VALUES
-- 103827878
(
        subq_2.c5),
      subq_2.c5) is NULL
