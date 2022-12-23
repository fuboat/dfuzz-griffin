WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c3 as c1, 
    cast(coalesce((select student_id from students)
        ,
      case when (subq_0.c3 ==
-- 1328674418
 (select student_id from students)
              ) 
          or (subq_0.c2 !=
-- 213594814
 subq_0.c4) then subq_0.c2 else subq_0.c2 end
        ) as DOUBLE) as c2
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          case when ((EXISTS (
                  select  
                      60 as c0, 
                      ref_0.student_id as c1, 
                      ref_1.student_id as c2
                    from 
                      students as ref_1
                    where EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          45 as c1, 
                          38 as c2, 
                          ref_2.student_id as c3
                        from 
                          students as ref_2
                        where ((select student_id from students)
                               LIKE
-- 869813362
 ref_0.student_id) 
                          and ((1=1))))) 
                or (ref_0.student_id <
-- 961135338
 ref_0.student_id)) 
              or (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_3.student_id as c1, 
                    ref_0.student_id as c2, 
                    (select student_id from students)
                       as c3, 
                    ref_0.student_id as c4, 
                    ref_3.student_id as c5, 
                    ref_3.student_id as c6, 
                    ref_0.student_id as c7
                  from 
                    students as ref_3
                  where ref_3.student_id is not NULL)) then ref_0.student_id else ref_0.student_id end
             as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
        where (ref_0.student_id <>
-- 280981337
 (select student_id from students)
              ) 
          or ((ref_0.student_id !=
-- 213594814
 (select student_id from students)
                ) 
            and ((select student_id from students)
                 <=
-- 2846977
 (select student_id from students)
                ))) as subq_0
  where case when ((1=1)) 
        or (subq_0.c2 >=
-- 817213073
 subq_0.c1) then subq_0.c5 else subq_0.c5 end
       !=
-- 213594814
 subq_0.c6)
select  
    RTRIM
-- 259322902
(
      cast(ref_6.c2 as DOUBLE)) as c0, 
    subq_1.c0 as c1, 
    ref_6.c1 as c2, 
    ref_6.c1 as c3, 
    subq_1.c0 as c4, 
    ref_6.c0 as c5, 
    ref_6.c2 as c6
  from 
    (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1
          from 
            students as ref_4
              inner join jennifer_0 as ref_5
              on ((ref_5.c0 >
-- 1236682857
 ref_5.c0) 
                  and (ref_4.student_id MOD
-- 1689630845
 ref_5.c1))
          where ref_5.c1 =
-- 1515607396
 ref_5.c0) as subq_1
      inner join jennifer_0 as ref_6
      on ((select student_id from students)
             MOD
-- 1689630845
 subq_1.c1)
  where (1=1)
