WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c1 as c1, 
    subq_0.c3 as c2, 
    subq_0.c3 as c3, 
    57 as c4, 
    cast(coalesce(cast(coalesce(subq_0.c0,
        cast(null as TEXT)) as TEXT),
      subq_0.c1) as TEXT) as c5, 
    subq_0.c1 as c6, 
    subq_0.c2 as c7, 
    subq_0.c3 as c8, 
    subq_0.c0 as c9, 
    case when EXISTS (
        select  
            subq_0.c2 as c0, 
            96 as c1, 
            ref_1.student_id as c2
          from 
            students as ref_1
          where (1=1)) then subq_0.c3 else subq_0.c3 end
       as c10, 
    subq_0.c3 as c11, 
    subq_0.c0 as c12
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          (select student_id from students)
             as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where ref_0.student_id ==
-- 915666051
 ref_0.student_id) as subq_0
  where case when subq_0.c3 MOD
-- 193462879
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
       >
-- 1659933610
 ROUND
-- 183714683
(
      cast(subq_0.c2 as DOUBLE),
      cast(subq_0.c0 as TEXT))), 

jennifer_1 AS (select  
    ref_2.student_id2 as c0, 
    case when ref_2.student_id LIKE
-- 790685205
 ref_2.student_id then ref_2.student_id2 else ref_2.student_id2 end
       as c1, 
    ref_2.student_id2 as c2, 
    21 as c3, 
    (select student_id from students)
       as c4, 
    ref_2.student_id2 as c5
  from 
    students as ref_2
  where ref_2.student_id <>
-- 1683951996
 ref_2.student_id), 

jennifer_2 AS (select  
    ref_3.student_id as c0, 
    (select student_id2 from students)
       as c1, 
    ref_3.student_id as c2, 
    ref_3.student_id2 as c3, 
    ref_3.student_id2 as c4, 
    ref_3.student_id as c5
  from 
    students as ref_3
  where ref_3.student_id2 is not NULL), 

jennifer_3 AS (select  
    subq_1.c5 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id as c2, 
          (select student_id from students)
             as c3, 
          ref_4.student_id as c4, 
          case when (EXISTS (
                select  
                    ref_5.student_id2 as c0, 
                    ref_5.student_id2 as c1, 
                    ref_4.student_id as c2, 
                    ref_5.student_id as c3, 
                    ref_5.student_id2 as c4
                  from 
                    students as ref_5
                  where ref_5.student_id2 LIKE
-- 1133480685
 ref_5.student_id)) 
              or (ref_4.student_id >=
-- 756459200
 ref_4.student_id) then ref_4.student_id else ref_4.student_id end
             as c5
        from 
          students as ref_4
        where EXISTS (
          select  
              ref_4.student_id2 as c0, 
              ref_6.student_id as c1, 
              ref_6.student_id2 as c2, 
              ref_4.student_id2 as c3, 
              ref_4.student_id2 as c4, 
              ref_6.student_id2 as c5, 
              ref_6.student_id as c6, 
              ref_6.student_id as c7, 
              ref_6.student_id as c8, 
              ref_6.student_id2 as c9, 
              ref_4.student_id2 as c10
            from 
              students as ref_6
            where ref_4.student_id <
-- 1963380683
 cast(null as DOUBLE))) as subq_1
  where (EXISTS (
      select  
          ref_8.student_id as c0, 
          ref_8.student_id as c1, 
          subq_1.c1 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_8.student_id2 as c4, 
          subq_1.c5 as c5, 
          ref_8.student_id2 as c6, 
          ref_7.student_id as c7, 
          ref_8.student_id as c8, 
          ref_7.student_id as c9, 
          subq_1.c5 as c10, 
          ref_8.student_id as c11, 
          ref_8.student_id2 as c12, 
          subq_1.c1 as c13, 
          ref_7.student_id as c14, 
          ref_8.student_id as c15, 
          (select student_id from students)
             as c16, 
          ref_7.student_id2 as c17, 
          subq_1.c1 as c18, 
          ref_8.student_id as c19
        from 
          students as ref_7
            inner join students as ref_8
            on (((1=1)) 
                or (EXISTS (
                  select  
                      subq_1.c5 as c0, 
                      subq_1.c2 as c1, 
                      ref_9.student_id2 as c2, 
                      ref_7.student_id2 as c3, 
                      subq_1.c2 as c4, 
                      ref_7.student_id as c5
                    from 
                      students as ref_9
                    where EXISTS (
                      select  
                          subq_1.c4 as c0
                        from 
                          students as ref_10
                        where (ref_7.student_id >=
-- 756459200
 subq_1.c4) 
                          and (ref_8.student_id2 is NULL)))))
        where ref_8.student_id <
-- 1963380683
 (select student_id from students)
            )) 
    or ((subq_1.c1 >
-- 1659933610
 subq_1.c4) 
      or (subq_1.c5 LIKE
-- 790685205
 subq_1.c4))), 

jennifer_4 AS (select  
    ref_12.student_id2 as c0, 
    ref_13.student_id as c1
  from 
    students as ref_11
        inner join students as ref_12
        on (((1=1)) 
            and ((1=1)))
      inner join students as ref_13
      on (ref_12.student_id is not NULL)
  where ref_11.student_id <=
-- 732840718
 ref_11.student_id)
select  
    ref_15.c2 as c0, 
    ExtractValue
-- 604917216
(
      cast(subq_3.c12 as TEXT),
      cast(subq_3.c8 as TEXT)) as c1, 
    COALESCE
-- 1428491755
(
      cast(case when (99 is not NULL) 
          or (ref_15.c0 is NULL) then subq_3.c5 else subq_3.c5 end
         as TEXT),
      cast(cast(null as DOUBLE) as DOUBLE)) as c2
  from 
    (select  
            (select student_id from students)
               as c0, 
            ref_14.c1 as c1, 
            ref_14.c4 as c2, 
            ref_14.c4 as c3, 
            ref_14.c3 as c4, 
            ref_14.c0 as c5
          from 
            jennifer_1 as ref_14
          where ref_14.c5 is NULL) as subq_2
      inner join jennifer_3 as ref_15
        inner join (select  
              ref_16.c0 as c0, 
              ref_16.c5 as c1, 
              ref_16.c5 as c2, 
              ref_16.c1 as c3, 
              ref_16.c3 as c4, 
              ref_16.c2 as c5, 
              ref_16.c1 as c6, 
              ref_16.c3 as c7, 
              ref_16.c0 as c8, 
              24 as c9, 
              (select student_id2 from students)
                 as c10, 
              ref_16.c2 as c11, 
              ref_16.c0 as c12
            from 
              jennifer_1 as ref_16
            where ((select student_id2 from students)
                   LIKE
-- 1133480685
 ref_16.c4) 
              or ((1<>1))) as subq_3
        on (ref_15.c1 is NULL)
      on (subq_2.c0 <=
-- 732840718
 ref_15.c1)
  where (1<>1)
