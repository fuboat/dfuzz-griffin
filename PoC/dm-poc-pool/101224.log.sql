WITH 
jennifer_0 AS (select  
    OCTET_LENGTH
-- 1139254568
(
      cast(ref_0.student_id2 as TEXT)) as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
  where (ref_0.student_id2 is not NULL) 
    or ((ref_0.student_id2 LIKE
-- 1133480685
 ref_0.student_id) 
      or ((1<>1)))), 

jennifer_1 AS (select  
    subq_0.c9 as c0, 
    subq_0.c10 as c1, 
    subq_0.c8 as c2, 
    subq_0.c13 as c3, 
    subq_0.c11 as c4, 
    subq_0.c13 as c5, 
    subq_0.c13 as c6, 
    subq_0.c11 as c7, 
    subq_0.c14 as c8
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          cast(coalesce(ref_3.student_id,
            ref_2.student_id) as DOUBLE) as c2, 
          42 as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id as c8, 
          ref_3.student_id as c9, 
          ref_2.student_id as c10, 
          ref_3.student_id as c11, 
          case when (ref_2.student_id !=
-- 1101902255
 ref_2.student_id) 
              or (ref_1.student_id =
-- 560838779
 ref_3.student_id) then ref_2.student_id else ref_2.student_id end
             as c12, 
          cast(nullif(ref_1.student_id,
            ref_3.student_id) as DOUBLE) as c13, 
          ref_2.student_id as c14, 
          ref_1.student_id2 as c15
        from 
          students as ref_1
              right join students as ref_2
              on (ref_1.student_id is not NULL)
            left join students as ref_3
            on ((1<>1))
        where (1<>1)) as subq_0
  where IFNULL
-- 1835181862
(
      cast(subq_0.c8 as DOUBLE),
      cast(subq_0.c15 as TEXT)) <>
-- 1683951996
 subq_0.c10), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c2 as c2, 
    subq_1.c3 as c3, 
    28 as c4, 
    SPACE
-- 1771604107
(
      cast(subq_1.c3 as DOUBLE)) as c5, 
    subq_1.c0 as c6
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id as c3
        from 
          students as ref_4
        where ref_4.student_id <
-- 1963380683
 ref_4.student_id) as subq_1
  where subq_1.c3 is NULL), 

jennifer_3 AS (select  
    subq_2.c5 as c0, 
    subq_2.c0 as c1, 
    (select student_id from students)
       as c2
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id2 as c4, 
          case when EXISTS (
              select  
                  ref_6.student_id as c0, 
                  ref_5.student_id2 as c1, 
                  ref_5.student_id as c2, 
                  ref_6.student_id as c3, 
                  ref_6.student_id as c4
                from 
                  students as ref_6
                where ref_5.student_id LIKE
-- 790685205
 ref_6.student_id) then ref_5.student_id else ref_5.student_id end
             as c5, 
          ref_5.student_id as c6
        from 
          students as ref_5
        where ref_5.student_id <
-- 1963380683
 ref_5.student_id) as subq_2
  where ((subq_2.c5 is NULL) 
      and (subq_2.c0 <>
-- 1683951996
 subq_2.c5)) 
    or (case when subq_2.c1 <>
-- 1683951996
 subq_2.c6 then subq_2.c5 else subq_2.c5 end
         ==
-- 915666051
 subq_2.c3)), 

jennifer_4 AS (select  
    subq_4.c0 as c0, 
    subq_4.c0 as c1, 
    subq_3.c0 as c2, 
    subq_4.c0 as c3, 
    subq_3.c0 as c4, 
    subq_4.c0 as c5, 
    subq_4.c0 as c6, 
    subq_3.c0 as c7, 
    subq_3.c0 as c8, 
    subq_4.c0 as c9, 
    subq_4.c0 as c10, 
    subq_4.c0 as c11, 
    subq_3.c0 as c12, 
    subq_4.c0 as c13
  from 
    (select  
            58 as c0
          from 
            students as ref_7
              left join students as ref_8
                inner join students as ref_9
                on (ref_8.student_id <=
-- 732840718
 ref_8.student_id)
              on (ref_7.student_id >
-- 1659933610
 ref_9.student_id)
          where (ref_7.student_id <=
-- 732840718
 ref_7.student_id) 
            or (ref_9.student_id2 is NULL)) as subq_3
      right join (select  
            ref_10.student_id2 as c0
          from 
            students as ref_10
          where EXISTS (
            select  
                ref_11.student_id as c0, 
                ref_10.student_id as c1, 
                ref_11.student_id as c2, 
                ref_10.student_id as c3, 
                ref_11.student_id as c4
              from 
                students as ref_11
              where ((ref_11.student_id >
-- 1659933610
 ref_11.student_id) 
                  and (ref_10.student_id <
-- 1963380683
 ref_10.student_id)) 
                and ((1<>1)))) as subq_4
      on ((1=1))
  where cast(null as DOUBLE) >=
-- 756459200
 cast(nullif(case when ((select student_id from students)
               >
-- 1659933610
 (select student_id from students)
              ) 
          and (((select student_id from students)
                 ==
-- 915666051
 cast(null as DOUBLE)) 
            and ((cast(null as DOUBLE) >=
-- 756459200
 (select student_id from students)
                  ) 
              and ((1=1)))) then case when (cast(null as DOUBLE) >
-- 1659933610
 cast(null as DOUBLE)) 
            and (((EXISTS (
                  select  
                      subq_4.c0 as c0
                    from 
                      students as ref_12
                    where ref_12.student_id LIKE
-- 790685205
 ref_12.student_id)) 
                and ((cast(null as DOUBLE) >
-- 1659933610
 (select student_id from students)
                      ) 
                  or ((1=1)))) 
              and ((select student_id from students)
                   MOD
-- 193462879
 (select student_id from students)
                  )) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           else case when (cast(null as DOUBLE) >
-- 1659933610
 cast(null as DOUBLE)) 
            and (((EXISTS (
                  select  
                      subq_4.c0 as c0
                    from 
                      students as ref_12
                    where ref_12.student_id LIKE
-- 790685205
 ref_12.student_id)) 
                and ((cast(null as DOUBLE) >
-- 1659933610
 (select student_id from students)
                      ) 
                  or ((1=1)))) 
              and ((select student_id from students)
                   MOD
-- 193462879
 (select student_id from students)
                  )) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           end
        ,
      case when subq_3.c0 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
        ) as DOUBLE))
select  
    ref_17.c0 as c0
  from 
    jennifer_3 as ref_13
      inner join (select  
              (select student_id from students)
                 as c0, 
              ref_15.c12 as c1, 
              ref_15.c12 as c2, 
              ref_15.c6 as c3, 
              ref_15.c11 as c4, 
              (select student_id2 from students)
                 as c5
            from 
              jennifer_2 as ref_14
                left join jennifer_4 as ref_15
                  right join students as ref_16
                  on (ref_16.student_id <
-- 1963380683
 ref_16.student_id)
                on ((1<>1))
            where (ref_14.c3 LIKE
-- 1848764488
 ref_15.c0) 
              or (ref_14.c3 <>
-- 1683951996
 ref_16.student_id)) as subq_5
        inner join jennifer_3 as ref_17
        on ((ref_17.c0 <>
-- 1683951996
 ref_17.c0) 
            and (subq_5.c3 LIKE
-- 1133480685
 ref_17.c2))
      on (ref_17.c2 >=
-- 756459200
 ref_17.c1)
  where (ref_17.c1 LIKE
-- 1848764488
 subq_5.c3) 
    or (ref_13.c1 <
-- 1963380683
 ref_13.c1)
