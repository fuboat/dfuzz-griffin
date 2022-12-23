WITH 
jennifer_0 AS (select  
    SUBSTR
-- 771387294
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    (select student_id from students)
       as c3, 
    case when subq_0.c0 <=
-- 1259378182
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_0.student_id2 as c6, 
                  ref_0.student_id as c7, 
                  ref_0.student_id2 as c8, 
                  ref_1.student_id2 as c9, 
                  ref_1.student_id2 as c10, 
                  ref_1.student_id as c11, 
                  ref_0.student_id2 as c12, 
                  ref_1.student_id as c13, 
                  ref_1.student_id as c14, 
                  ref_0.student_id as c15, 
                  ref_0.student_id as c16, 
                  ref_1.student_id2 as c17, 
                  ref_1.student_id2 as c18, 
                  ref_1.student_id2 as c19, 
                  ref_0.student_id2 as c20, 
                  ref_0.student_id as c21
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1407155919
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id MOD
-- 2095220412
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c0 as c0, 
        subq_1.c10 as c1, 
        subq_0.c0 as c2, 
        subq_1.c0 as c3, 
        subq_1.c5 as c4, 
        subq_1.c6 as c5, 
        subq_1.c7 as c6
      from 
        (select  
              subq_0.c0 as c0, 
              ref_2.student_id2 as c1, 
              subq_0.c0 as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id as c4, 
              ref_2.student_id as c5, 
              ref_2.student_id as c6, 
              ref_2.student_id as c7, 
              ref_2.student_id2 as c8, 
              ref_2.student_id2 as c9, 
              ref_2.student_id as c10, 
              subq_0.c0 as c11, 
              subq_0.c0 as c12, 
              subq_0.c0 as c13
            from 
              students as ref_2
            where ((1<>1)) 
              and (EXISTS (
                select  
                    subq_0.c0 as c0
                  from 
                    students as ref_3
                  where ref_2.student_id2 is NULL))) as subq_1
      where subq_1.c4 is not NULL))
select  
    ref_8.student_id2 as c0, 
    ref_8.student_id2 as c1, 
    SUBSTRING
-- 1567049325
(
      cast(subq_2.c0 as DOUBLE)) as c2, 
    ref_8.student_id as c3, 
    5 as c4, 
    ref_10.student_id as c5, 
    ref_10.student_id2 as c6, 
    subq_2.c4 as c7, 
    DEGREES
-- 65703554
(
      cast(subq_2.c6 as DOUBLE)) as c8, 
    ref_9.student_id2 as c9, 
    case when ref_8.student_id <
-- 1727760536
 ref_9.student_id then 7 else 7 end
       as c10, 
    ref_8.student_id2 as c11, 
    subq_2.c5 as c12, 
    ref_9.student_id as c13
  from 
    (select  
            ref_4.c1 as c0, 
            34 as c1, 
            ref_5.c3 as c2, 
            ref_4.c2 as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id as c5, 
            ref_5.c1 as c6, 
            ref_4.c4 as c7, 
            ref_4.c4 as c8
          from 
            jennifer_0 as ref_4
              inner join jennifer_0 as ref_5
                inner join students as ref_6
                on (ref_6.student_id2 is NULL)
              on (ref_5.c1 LIKE
-- 1407155919
 ref_6.student_id)
          where EXISTS (
            select  
                ref_4.c3 as c0, 
                ref_6.student_id as c1, 
                ref_5.c0 as c2, 
                ref_4.c4 as c3, 
                ref_5.c1 as c4, 
                ref_4.c0 as c5, 
                ref_4.c2 as c6, 
                ref_7.student_id2 as c7, 
                ref_4.c1 as c8, 
                54 as c9
              from 
                students as ref_7
              where ref_4.c1 is not NULL)) as subq_2
      inner join students as ref_8
        inner join students as ref_9
          right join students as ref_10
          on (ref_9.student_id LIKE
-- 1407155919
 ref_9.student_id)
        on (ref_8.student_id is NULL)
      on ((1=1))
  where ref_9.student_id !=
-- 488204782
 ref_10.student_id
