WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1, 
    subq_0.c8 as c2, 
    ref_0.student_id2 as c3, 
    ref_0.student_id as c4, 
    subq_0.c8 as c5, 
    case when subq_0.c2 >=
-- 1991241042
 cast(coalesce(subq_0.c8,
          subq_0.c5) as DOUBLE) then subq_0.c4 else subq_0.c4 end
       as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id as c8, 
    ref_0.student_id as c9, 
    subq_0.c1 as c10, 
    subq_0.c0 as c11
  from 
    students as ref_0
      left join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id as c5, 
            ref_1.student_id as c6, 
            ref_1.student_id2 as c7, 
            ref_1.student_id as c8
          from 
            students as ref_1
          where ref_1.student_id2 is not NULL) as subq_0
      on (ref_0.student_id ==
-- 158535326
 subq_0.c0)
  where (case when subq_0.c3 =
-- 47830643
 subq_0.c6 then subq_0.c0 else subq_0.c0 end
         <>
-- 1026201114
 subq_0.c8) 
    and ((subq_0.c2 LIKE
-- 610645107
 subq_0.c7) 
      and (cast(null as DOUBLE) >=
-- 1991241042
 subq_0.c6))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_1.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_3.student_id2 as c1, 
                  ref_3.student_id2 as c2, 
                  ref_2.student_id2 as c3
                from 
                  students as ref_3
                where ((ref_2.student_id MOD
-- 1405097218
 cast(null as DOUBLE)) 
                    or (((select student_id from students)
                           LIKE
-- 610645107
 ref_3.student_id2) 
                      or ((select student_id from students)
                           <
-- 891528784
 ref_2.student_id))) 
                  and (ref_3.student_id >=
-- 1991241042
 ref_3.student_id)) then ref_2.student_id else ref_2.student_id end
             as c0
        from 
          students as ref_2
        where (ref_2.student_id2 is NULL) 
          and (ref_2.student_id >=
-- 1991241042
 ref_2.student_id)) as subq_1
  where EXISTS (
    select distinct 
        subq_1.c0 as c0, 
        subq_2.c1 as c1
      from 
        (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id as c1, 
              subq_1.c0 as c2
            from 
              students as ref_4
            where subq_1.c0 >=
-- 1991241042
 ref_4.student_id) as subq_2
      where subq_2.c0 is not NULL)), 

jennifer_2 AS (select  
    subq_3.c1 as c0, 
    subq_3.c2 as c1
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2
        from 
          students as ref_5
        where EXISTS (
          select  
              ref_5.student_id as c0, 
              ref_5.student_id2 as c1, 
              ref_6.student_id as c2, 
              ref_5.student_id2 as c3, 
              ref_6.student_id2 as c4
            from 
              students as ref_6
            where ref_6.student_id !=
-- 757950880
 ref_5.student_id)) as subq_3
  where case when subq_3.c0 LIKE
-- 610645107
 (select student_id2 from students)
           then subq_3.c0 else subq_3.c0 end
       ==
-- 158535326
 subq_3.c1)
select  
    subq_4.c1 as c0
  from 
    (select  
          ref_8.c6 as c0, 
          ref_8.c1 as c1, 
          ref_7.student_id2 as c2, 
          ref_8.c10 as c3, 
          ref_7.student_id as c4, 
          ref_8.c8 as c5, 
          ref_7.student_id as c6, 
          ref_7.student_id2 as c7, 
          ref_8.c5 as c8, 
          ref_8.c10 as c9, 
          ref_7.student_id as c10, 
          ref_8.c8 as c11, 
          ref_7.student_id as c12, 
          ref_8.c2 as c13, 
          ref_7.student_id2 as c14, 
          8 as c15, 
          (select student_id2 from students)
             as c16, 
          ref_8.c10 as c17, 
          ref_7.student_id2 as c18, 
          ref_8.c0 as c19
        from 
          students as ref_7
            right join jennifer_0 as ref_8
            on (((1<>1)) 
                and (EXISTS (
                  select  
                      ref_8.c2 as c0, 
                      ref_9.c0 as c1
                    from 
                      jennifer_1 as ref_9
                    where (1=1))))
        where ref_8.c2 !=
-- 757950880
 ref_7.student_id) as subq_4
  where subq_4.c5 !=
-- 757950880
 case when subq_4.c3 LIKE
-- 1255251761
 subq_4.c19 then subq_4.c10 else subq_4.c10 end
      
