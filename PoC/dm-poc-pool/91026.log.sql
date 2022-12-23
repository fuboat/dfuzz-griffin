WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
      right join (select  
            ref_1.student_id2 as c0
          from 
            students as ref_1
          where ref_1.student_id LIKE
-- 1622595011
 cast(null as DOUBLE)) as subq_0
      on ((ref_0.student_id2 is not NULL) 
          or ((1<>1)))
  where subq_0.c0 is NULL), 

jennifer_1 AS (select  
    subq_1.c3 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0, 
                  ref_2.student_id2 as c1, 
                  ref_3.student_id2 as c2, 
                  ref_3.student_id as c3, 
                  ref_3.student_id as c4, 
                  ref_3.student_id2 as c5, 
                  44 as c6, 
                  ref_3.student_id as c7, 
                  6 as c8
                from 
                  students as ref_3
                where (EXISTS (
                    select  
                        67 as c0, 
                        ref_2.student_id as c1, 
                        ref_2.student_id2 as c2, 
                        35 as c3
                      from 
                        students as ref_4
                      where (select student_id2 from students)
                           LIKE
-- 529508606
 ref_2.student_id2)) 
                  or (ref_2.student_id >=
-- 2023159745
 ref_3.student_id)) then ref_2.student_id else ref_2.student_id end
             as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_2
        where ref_2.student_id <>
-- 2136363551
 ref_2.student_id) as subq_1
  where ((subq_1.c2 =
-- 1932649716
 subq_1.c1) 
      or (subq_1.c2 <>
-- 2136363551
 subq_1.c1)) 
    or (EXISTS (
      select  
          ref_5.student_id as c0, 
          subq_1.c3 as c1, 
          ref_5.student_id as c2, 
          subq_1.c3 as c3, 
          subq_1.c1 as c4, 
          subq_1.c0 as c5, 
          (select student_id2 from students)
             as c6, 
          subq_1.c0 as c7
        from 
          students as ref_5
        where subq_1.c2 <
-- 1781801511
 subq_1.c1))), 

jennifer_2 AS (select  
    subq_2.c2 as c0, 
    case when subq_2.c2 >=
-- 2023159745
 case when ((subq_2.c1 is NULL) 
              or (subq_2.c0 LIKE
-- 1963140091
 subq_2.c2)) 
            and (EXISTS (
              select  
                  ref_8.student_id2 as c0
                from 
                  students as ref_8
                where ref_8.student_id is NULL)) then subq_2.c2 else subq_2.c2 end
           then ref_7.student_id2 else ref_7.student_id2 end
       as c1, 
    ref_7.student_id as c2
  from 
    (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id as c2, 
            ref_6.student_id2 as c3
          from 
            students as ref_6
          where ref_6.student_id !=
-- 317457580
 ref_6.student_id) as subq_2
      inner join students as ref_7
      on ((1<>1))
  where subq_2.c0 is not NULL)
select  
    cast(nullif(subq_3.c2,
      subq_3.c2) as INT) as c0
  from 
    (select  
          ref_9.c2 as c0, 
          ref_9.c1 as c1, 
          3 as c2, 
          ref_9.c0 as c3
        from 
          jennifer_2 as ref_9
        where EXISTS (
          select  
              42 as c0
            from 
              jennifer_1 as ref_10
            where ref_9.c2 <>
-- 2136363551
 ref_9.c2)) as subq_3
  where subq_3.c2 is NULL
