WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c2 as c1, 
    cast(coalesce((select student_id2 from students)
        ,
      subq_0.c0) as TEXT) as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where EXISTS (
    select distinct 
        subq_0.c2 as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        subq_1.c1 as c3, 
        subq_0.c3 as c4, 
        subq_0.c4 as c5, 
        subq_1.c1 as c6
      from 
        (select  
              ref_1.student_id as c0, 
              ref_1.student_id as c1
            from 
              students as ref_1
            where ((subq_0.c4 LIKE
-- 792389733
 subq_0.c3) 
                or ((ref_1.student_id2 is not NULL) 
                  or ((1<>1)))) 
              and (subq_0.c3 !=
-- 2019271173
 subq_0.c1)) as subq_1
      where case when subq_1.c1 LIKE
-- 1523958425
 subq_0.c0 then subq_1.c1 else subq_1.c1 end
           <=
-- 1065066623
 subq_0.c3)), 

jennifer_1 AS (select  
    subq_2.c2 as c0, 
    subq_2.c4 as c1, 
    (select student_id from students)
       as c2, 
    subq_2.c3 as c3, 
    subq_2.c2 as c4, 
    (select student_id from students)
       as c5, 
    subq_2.c3 as c6, 
    subq_2.c3 as c7
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          case when (ref_2.student_id2 is NULL) 
              or (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_2.student_id as c1, 
                    (select student_id2 from students)
                       as c2
                  from 
                    students as ref_3
                  where ref_2.student_id2 LIKE
-- 1891766632
 ref_2.student_id2)) then ref_2.student_id else ref_2.student_id end
             as c3, 
          ref_2.student_id2 as c4
        from 
          students as ref_2
        where ref_2.student_id <
-- 878262431
 ref_2.student_id) as subq_2
  where (((subq_2.c3 is not NULL) 
        or ((subq_2.c0 is not NULL) 
          and (subq_2.c3 MOD
-- 1566127179
 subq_2.c0))) 
      and (subq_2.c0 ==
-- 693856841
 subq_2.c3)) 
    or (subq_2.c4 is not NULL)), 

jennifer_2 AS (select  
    subq_3.c3 as c0
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id as c4
        from 
          students as ref_4
        where ref_4.student_id =
-- 24798203
 ref_4.student_id) as subq_3
  where cast(null as TEXT) LIKE
-- 880289773
 cast(coalesce(subq_3.c3,
      subq_3.c3) as DOUBLE))
select  
    case when subq_4.c0 is NULL then subq_4.c0 else subq_4.c0 end
       as c0
  from 
    (select  
          (select student_id from students)
             as c0
        from 
          jennifer_1 as ref_5
                left join students as ref_6
                on (ref_5.c7 LIKE
-- 792389733
 ref_5.c6)
              right join students as ref_7
              on (ref_7.student_id2 is NULL)
            inner join jennifer_0 as ref_8
            on ((ref_8.c2 LIKE
-- 1891766632
 ref_7.student_id2) 
                and ((1<>1)))
        where EXISTS (
          select  
              ref_5.c3 as c0, 
              ref_8.c2 as c1, 
              ref_9.c4 as c2, 
              ref_8.c0 as c3, 
              ref_5.c3 as c4, 
              ref_7.student_id as c5, 
              ref_5.c0 as c6, 
              ref_6.student_id as c7, 
              ref_7.student_id2 as c8, 
              ref_8.c0 as c9, 
              ref_9.c1 as c10, 
              53 as c11
            from 
              jennifer_1 as ref_9
            where (ref_9.c6 =
-- 24798203
 ref_9.c6) 
              or (ref_9.c3 <>
-- 1068250649
 ref_8.c0))) as subq_4
  where (1<>1)
