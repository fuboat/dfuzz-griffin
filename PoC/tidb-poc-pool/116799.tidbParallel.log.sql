WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    subq_0.c2 as c2
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where ref_0.ttt !=
-- 1150678725
 ref_0.ttt) as subq_0
  where (case when subq_0.c1 is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         &&
-- 1188798993
 subq_0.c0) 
    or (subq_0.c0 is not NULL)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c2 as c1, 
    ref_2.xxxxxxxx as c2, 
    subq_1.c3 as c3, 
    ref_2.student_id4 as c4, 
    ref_4.student_id as c5
  from 
    students as ref_1
          inner join students3 as ref_2
          on ((1<>1))
        right join (select  
              ref_3.ttt as c0, 
              ref_3.student_id4 as c1, 
              ref_3.student_id4 as c2, 
              ref_3.xxxxxxxx as c3, 
              ref_3.xxxxxxxx as c4
            from 
              students3 as ref_3
            where ref_3.xxxxxxxx AND
-- 592841559
 ref_3.ttt) as subq_1
        on ((((1<>1)) 
              or (((1=1)) 
                or (ref_1.student_id3 is not NULL))) 
            or (ref_1.student_id <=
-- 434961248
 subq_1.c0))
      inner join students as ref_4
      on ((ref_4.student_id is NULL) 
          or (ref_1.student_id AND
-- 947253929
 ref_2.student_id4))
  where subq_1.c1 ^
-- 2054866868
 ref_2.xxxxxxxx), 

jennifer_2 AS (select  
    ref_5.student_id as c0, 
    subq_2.c1 as c1, 
    (select student_id3 from students)
       as c2, 
    subq_2.c0 as c3, 
    subq_2.c4 as c4, 
    ref_5.student_id as c5
  from 
    students as ref_5
      left join (select  
            ref_7.student_id as c0, 
            ref_8.ttt as c1, 
            ref_6.student_id as c2, 
            1 as c3, 
            ref_6.student_id3 as c4, 
            ref_7.student_id2 as c5, 
            ref_8.ttt as c6
          from 
            students as ref_6
                left join students as ref_7
                on (ref_7.student_id2 is not NULL)
              right join students3 as ref_8
              on ((ref_8.ttt ||
-- 678565055
 ref_6.student_id3) 
                  and ((1<>1)))
          where ((ref_8.ttt is not NULL) 
              or ((select ttt from students3)
                   &&
-- 2006900989
 ref_6.student_id3)) 
            or (ref_6.student_id3 <=
-- 434961248
 ref_8.ttt)) as subq_2
      on (subq_2.c6 ||
-- 1478332816
 (select xxxxxxxx from students3)
            )
  where ref_5.student_id2 is NULL)
select  
    nullif(subq_3.c4,
      nullif(subq_3.c4,
        subq_3.c4)) as c0
  from 
    (select  
          ref_9.student_id3 as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id2 as c2, 
          ref_10.c2 as c3, 
          ref_10.c0 as c4
        from 
          students as ref_9
            left join jennifer_0 as ref_10
            on ((ref_10.c1 >
-- 1408251096
 ref_10.c0) 
                or (ref_9.student_id2 is NULL))
        where EXISTS (
          select  
              ref_10.c2 as c0, 
              ref_9.student_id3 as c1, 
              ref_10.c1 as c2, 
              ref_10.c2 as c3
            from 
              jennifer_2 as ref_11
            where EXISTS (
              select  
                  ref_10.c2 as c0, 
                  49 as c1
                from 
                  jennifer_1 as ref_12
                where ref_12.c3 =
-- 946181550
 ref_9.student_id2))) as subq_3
  where (VALUES
-- 660271809
(
        subq_3.c2) XOR
-- 1865463985
 JSON_KEYS
-- 1810006501
(
        subq_3.c0,
        subq_3.c4)) 
    or (null !=
-- 636261977
 null)
