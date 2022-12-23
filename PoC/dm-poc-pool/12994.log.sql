WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    subq_1.c2 as c1
  from 
    (select  
          subq_0.c2 as c0, 
          subq_0.c4 as c1, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  subq_0.c0 as c1, 
                  ref_1.xxxxxxxx as c2, 
                  subq_0.c4 as c3, 
                  ref_1.xxxxxxxx as c4, 
                  subq_0.c1 as c5, 
                  ref_1.xxxxxxxx as c6, 
                  subq_0.c2 as c7
                from 
                  students3 as ref_1
                where (subq_0.c5 is not NULL) 
                  or (subq_0.c5 LIKE
-- 1473271908
 ref_1.xxxxxxxx)) then subq_0.c0 else subq_0.c0 end
             as c2
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id3 as c5
              from 
                students as ref_0
              where ref_0.student_id2 <
-- 842670719
 ref_0.student_id3) as subq_0
        where subq_0.c3 >=
-- 1322983567
 subq_0.c3) as subq_1
  where ((((subq_1.c2 LIKE
-- 891616533
 subq_1.c2) 
          and (subq_1.c1 <>
-- 727527773
 subq_1.c2)) 
        and (EXISTS (
          select  
              subq_1.c2 as c0, 
              subq_1.c1 as c1, 
              ref_2.student_id3 as c2, 
              subq_1.c0 as c3, 
              (select student_id2 from students)
                 as c4, 
              subq_1.c2 as c5, 
              subq_1.c0 as c6, 
              (select student_id3 from students)
                 as c7, 
              subq_1.c0 as c8, 
              subq_1.c2 as c9, 
              (select student_id from students)
                 as c10
            from 
              students as ref_2
            where ((1<>1)) 
              or ((select xxxxxxxx from students3)
                   LIKE
-- 973298730
 cast(null as TEXT))))) 
      or ((subq_1.c2 <=
-- 102506685
 55) 
        or (subq_1.c1 =
-- 1275710679
 cast(coalesce(subq_1.c0,
            subq_1.c2) as INT)))) 
    or (subq_1.c2 is not NULL))
select  
    ref_5.student_id3 as c0, 
    ref_7.xxxxxxxx as c1, 
    subq_2.c6 as c2, 
    ref_6.student_id2 as c3, 
    (select student_id3 from students)
       as c4, 
    ref_5.student_id3 as c5, 
    ref_4.student_id as c6, 
    ref_4.student_id as c7, 
    ref_6.student_id3 as c8, 
    ref_4.student_id3 as c9
  from 
    (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id3 as c3, 
            ref_3.student_id as c4, 
            42 as c5, 
            ref_3.student_id as c6, 
            ref_3.student_id as c7, 
            ref_3.student_id3 as c8, 
            ref_3.student_id3 as c9, 
            ref_3.student_id3 as c10, 
            ref_3.student_id3 as c11
          from 
            students as ref_3
          where (((1=1)) 
              and ((ref_3.student_id2 LIKE
-- 891616533
 ref_3.student_id3) 
                or (ref_3.student_id =
-- 1275710679
 ref_3.student_id))) 
            or ((select student_id from students)
                 ==
-- 555680018
 ref_3.student_id3)) as subq_2
      inner join students as ref_4
          left join students as ref_5
              inner join students as ref_6
              on (((ref_5.student_id !=
-- 1284884942
 ref_5.student_id3) 
                    and ((1<>1))) 
                  or (ref_6.student_id2 is NULL))
            right join students3 as ref_7
            on (ref_5.student_id3 >=
-- 1322983567
 ref_6.student_id2)
          on ((ref_5.student_id >
-- 1316352683
 ref_5.student_id3) 
              and (ref_5.student_id is not NULL))
        left join (select  
              ref_8.xxxxxxxx as c0
            from 
              students3 as ref_8
            where 93 <
-- 842670719
 28) as subq_3
        on (ref_4.student_id2 <>
-- 727527773
 ref_6.student_id3)
      on (EXISTS (
          select  
              subq_2.c11 as c0, 
              subq_3.c0 as c1, 
              ref_5.student_id3 as c2, 
              ref_6.student_id2 as c3, 
              ref_9.c0 as c4, 
              subq_2.c3 as c5, 
              ref_4.student_id3 as c6
            from 
              jennifer_0 as ref_9
            where EXISTS (
              select  
                  ref_9.c1 as c0, 
                  ref_9.c0 as c1
                from 
                  students as ref_10
                where ref_6.student_id3 <>
-- 727527773
 subq_2.c7)))
  where (((1<>1)) 
      or (((1<>1)) 
        and (subq_3.c0 LIKE
-- 1153581734
 ref_6.student_id))) 
    or (subq_3.c0 is NULL)
