WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    ref_0.xxxxxxxx as c2, 
    subq_0.c0 as c3
  from 
    students3 as ref_0
      right join (select  
            ref_1.student_id2 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id2 as c2, 
            ref_1.student_id as c3
          from 
            students as ref_1
              right join students as ref_2
              on (ref_1.student_id2 >
-- 2126959465
 97)
          where (1<>1)) as subq_0
      on (subq_0.c3 is NULL)
  where subq_0.c3 <=
-- 1902388397
 subq_0.c2), 

jennifer_1 AS (select  
    case when EXISTS (
        select  
            ref_6.student_id3 as c0, 
            subq_1.c0 as c1, 
            subq_1.c2 as c2, 
            subq_1.c3 as c3, 
            ref_5.student_id3 as c4, 
            ref_6.student_id as c5, 
            subq_1.c5 as c6, 
            subq_1.c4 as c7, 
            10 as c8, 
            ref_6.student_id as c9, 
            ref_6.student_id3 as c10, 
            subq_1.c3 as c11, 
            ref_5.student_id3 as c12
          from 
            students as ref_5
              right join students as ref_6
              on (subq_1.c1 LIKE
-- 610723921
 (select xxxxxxxx from students3)
                    )
          where subq_1.c1 >
-- 2126959465
 ref_6.student_id) then subq_1.c3 else subq_1.c3 end
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c4 as c2, 
    subq_1.c5 as c3, 
    SUBSTRING
-- 1413908721
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c4, 
    subq_1.c5 as c5
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id3 as c1, 
          ref_3.student_id3 as c2, 
          ref_3.student_id2 as c3, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_4.student_id2 as c1, 
                  ref_4.student_id3 as c2, 
                  ref_3.student_id as c3
                from 
                  students as ref_4
                where (select xxxxxxxx from students3)
                     LIKE
-- 1009626871
 ref_3.student_id) then ref_3.student_id else ref_3.student_id end
             as c4, 
          ref_3.student_id2 as c5
        from 
          students as ref_3
        where ref_3.student_id2 >=
-- 217581027
 ref_3.student_id3) as subq_1
  where cast(coalesce(subq_1.c2,
      case when EXISTS (
          select  
              ref_7.xxxxxxxx as c0, 
              subq_1.c4 as c1
            from 
              students3 as ref_7
            where subq_1.c4 !=
-- 1926436836
 subq_1.c3) then subq_1.c4 else subq_1.c4 end
        ) as INT) <
-- 475731703
 cast(coalesce(subq_1.c2,
      subq_1.c4) as INT))
select  
    subq_2.c5 as c0, 
    subq_2.c3 as c1
  from 
    (select  
          ref_8.c0 as c0, 
          (select student_id from students)
             as c1, 
          ref_9.c4 as c2, 
          ref_8.c1 as c3, 
          ref_8.c0 as c4, 
          ref_8.c5 as c5
        from 
          jennifer_1 as ref_8
            inner join jennifer_1 as ref_9
            on (EXISTS (
                select  
                    ref_9.c3 as c0, 
                    ref_8.c1 as c1, 
                    ref_9.c5 as c2, 
                    ref_10.xxxxxxxx as c3, 
                    ref_9.c2 as c4, 
                    ref_8.c1 as c5, 
                    ref_9.c2 as c6, 
                    ref_10.xxxxxxxx as c7, 
                    ref_8.c2 as c8, 
                    ref_10.xxxxxxxx as c9, 
                    ref_10.xxxxxxxx as c10, 
                    ref_10.xxxxxxxx as c11, 
                    ref_9.c3 as c12
                  from 
                    students3 as ref_10
                  where (1=1)))
        where (1<>1)) as subq_2
  where ((1<>1)) 
    or ((1<>1))
