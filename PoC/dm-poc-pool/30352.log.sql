WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    (select student_id2 from students)
       as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8, 
    (select student_id2 from students)
       as c9, 
    (select student_id2 from students)
       as c10, 
    subq_0.c1 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c1 as c14, 
    subq_0.c1 as c15, 
    UCASE
-- 627992393
(
      cast(subq_0.c1 as DOUBLE)) as c16, 
    subq_0.c1 as c17
  from 
    (select  
          ref_1.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_1.student_id2 as c5, 
                  ref_2.student_id as c6, 
                  ref_2.student_id as c7
                from 
                  students as ref_3
                where ref_0.student_id LIKE
-- 410409117
 ref_1.student_id2) then ref_1.student_id else ref_1.student_id end
             as c1
        from 
          students as ref_0
            right join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id !=
-- 733053144
 ref_2.student_id)
            on (ref_2.student_id !=
-- 733053144
 ref_2.student_id)
        where ref_0.student_id2 is NULL) as subq_0
  where EXISTS (
    select  
        subq_1.c5 as c0, 
        case when (subq_1.c3 ==
-- 1081174232
 subq_1.c6) 
            or ((1=1)) then subq_0.c1 else subq_0.c1 end
           as c1, 
        (select student_id from students)
           as c2, 
        subq_1.c0 as c3, 
        subq_0.c1 as c4
      from 
        (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id as c1, 
              ref_4.student_id2 as c2, 
              (select student_id from students)
                 as c3, 
              subq_0.c1 as c4, 
              80 as c5, 
              ref_4.student_id as c6, 
              ref_4.student_id as c7, 
              ref_4.student_id2 as c8, 
              subq_0.c0 as c9, 
              subq_0.c0 as c10
            from 
              students as ref_4
            where ref_4.student_id is NULL) as subq_1
      where subq_0.c0 is not NULL)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_7.student_id2 as c1, 
    case when ref_5.student_id2 LIKE
-- 1516266761
 ref_5.student_id2 then ref_5.student_id2 else ref_5.student_id2 end
       as c2, 
    subq_2.c0 as c3
  from 
    students as ref_5
        right join (select  
              ref_6.student_id as c0
            from 
              students as ref_6
            where (ref_6.student_id <
-- 672655340
 ref_6.student_id) 
              and (ref_6.student_id LIKE
-- 1941690360
 ref_6.student_id)) as subq_2
        on (ref_5.student_id2 LIKE
-- 847228023
 ref_5.student_id)
      inner join students as ref_7
      on (subq_2.c0 is not NULL)
  where (EXISTS (
      select  
          ref_5.student_id as c0, 
          (select student_id from students)
             as c1, 
          subq_2.c0 as c2, 
          ref_7.student_id2 as c3, 
          subq_2.c0 as c4, 
          ref_8.student_id as c5, 
          ref_7.student_id as c6, 
          ref_5.student_id2 as c7
        from 
          students as ref_8
        where subq_2.c0 is NULL)) 
    and (ref_7.student_id ==
-- 1081174232
 ref_5.student_id))
select  
    subq_3.c0 as c0, 
    ref_9.c3 as c1
  from 
    jennifer_1 as ref_9
      inner join (select  
            ref_10.c1 as c0, 
            ref_10.c0 as c1, 
            (select student_id from students)
               as c2, 
            ref_10.c2 as c3, 
            ref_10.c2 as c4
          from 
            jennifer_1 as ref_10
              left join jennifer_0 as ref_11
              on ((1=1))
          where ref_11.c11 !=
-- 733053144
 ref_11.c17) as subq_3
      on (subq_3.c4 is not NULL)
  where (1=1)
