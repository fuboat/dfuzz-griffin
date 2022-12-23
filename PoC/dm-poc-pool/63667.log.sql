WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    LPAD
-- 925277874
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) as c2, 
    subq_0.c0 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c1 as c7, 
    subq_0.c1 as c8, 
    subq_0.c1 as c9
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where ref_0.student_id <
-- 1814414250
 ref_0.student_id) as subq_0
  where (subq_0.c1 ==
-- 1570635726
 subq_0.c1) 
    or (EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          subq_0.c1 as c4, 
          subq_0.c0 as c5, 
          subq_0.c1 as c6, 
          18 as c7, 
          subq_0.c1 as c8, 
          subq_0.c0 as c9, 
          ref_1.student_id2 as c10, 
          (select student_id2 from students)
             as c11, 
          subq_0.c0 as c12, 
          ref_1.student_id2 as c13, 
          ref_1.student_id as c14, 
          subq_0.c1 as c15, 
          ref_1.student_id as c16, 
          subq_0.c0 as c17, 
          subq_0.c0 as c18
        from 
          students as ref_1
        where (select student_id from students)
             LIKE
-- 437613210
 ref_1.student_id2))), 

jennifer_1 AS (select  
    ref_4.student_id2 as c0, 
    REPLACE
-- 1429736019
(
      cast(case when (((ref_2.student_id MOD
-- 1914603038
 ref_2.student_id) 
              and (ref_4.student_id =
-- 1414242453
 ref_2.student_id)) 
            and (((ref_2.student_id2 is not NULL) 
                or ((subq_1.c1 LIKE
-- 1285461672
 subq_1.c1) 
                  or (ref_4.student_id =
-- 1414242453
 ref_2.student_id))) 
              or (ref_2.student_id ==
-- 1570635726
 ref_4.student_id))) 
          and (ref_2.student_id ==
-- 1570635726
 ref_2.student_id) then ref_2.student_id2 else ref_2.student_id2 end
         as TEXT),
      cast(ref_2.student_id2 as TEXT)) as c1
  from 
    students as ref_2
        inner join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1
            from 
              students as ref_3
            where (ref_3.student_id >=
-- 113734352
 ref_3.student_id) 
              and (((ref_3.student_id2 LIKE
-- 1285461672
 ref_3.student_id2) 
                  or (((1=1)) 
                    and (ref_3.student_id <>
-- 1214259954
 ref_3.student_id))) 
                or (((ref_3.student_id <
-- 1814414250
 ref_3.student_id) 
                    and (ref_3.student_id is NULL)) 
                  or ((ref_3.student_id !=
-- 1655440581
 ref_3.student_id) 
                    and (ref_3.student_id >=
-- 113734352
 ref_3.student_id))))) as subq_1
        on ((1=1))
      left join students as ref_4
      on (ref_2.student_id = ref_4.student_id )
  where (ref_2.student_id2 LIKE
-- 1285461672
 ref_2.student_id2) 
    or ((1=1))), 

jennifer_2 AS (select  
    subq_2.c3 as c0, 
    subq_2.c11 as c1, 
    cast(coalesce(subq_2.c0,
      subq_2.c6) as DOUBLE) as c2, 
    subq_2.c1 as c3
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id as c2, 
          ref_5.student_id as c3, 
          case when EXISTS (
              select  
                  ref_6.student_id2 as c0, 
                  ref_5.student_id as c1, 
                  ref_6.student_id2 as c2, 
                  ref_5.student_id2 as c3, 
                  ref_5.student_id2 as c4
                from 
                  students as ref_6
                where (ref_5.student_id LIKE
-- 437613210
 ref_6.student_id2) 
                  and ((1<>1))) then ref_5.student_id2 else ref_5.student_id2 end
             as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id as c6, 
          (select student_id from students)
             as c7, 
          ref_5.student_id as c8, 
          ref_5.student_id2 as c9, 
          ref_5.student_id2 as c10, 
          ref_5.student_id2 as c11
        from 
          students as ref_5
        where ((1=1)) 
          and (ref_5.student_id !=
-- 1655440581
 ref_5.student_id)) as subq_2
  where (EXISTS (
      select  
          subq_2.c4 as c0, 
          subq_2.c8 as c1, 
          subq_2.c4 as c2, 
          ref_7.student_id as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id2 as c5
        from 
          students as ref_7
        where (subq_2.c0 !=
-- 1655440581
 subq_2.c6) 
          or (subq_2.c2 ==
-- 1570635726
 subq_2.c0))) 
    or ((subq_2.c0 is not NULL) 
      and (subq_2.c0 LIKE
-- 1895861096
 subq_2.c0)))
select  
    ref_13.c0 as c0, 
    ref_13.c0 as c1, 
    (select student_id from students)
       as c2, 
    subq_3.c5 as c3, 
    ref_10.c0 as c4, 
    ref_10.c1 as c5
  from 
    (select  
                ref_8.c1 as c0, 
                ref_9.student_id as c1, 
                ref_8.c0 as c2, 
                ref_8.c0 as c3, 
                ref_9.student_id as c4, 
                ref_8.c1 as c5, 
                ref_9.student_id as c6, 
                ref_8.c1 as c7
              from 
                jennifer_2 as ref_8
                  inner join students as ref_9
                  on (ref_8.c2 ==
-- 1570635726
 ref_9.student_id)
              where ref_8.c3 is NULL) as subq_3
          inner join jennifer_1 as ref_10
          on ((subq_3.c7 LIKE
-- 1285461672
 subq_3.c7) 
              or ((1<>1)))
        inner join jennifer_1 as ref_11
        on ((EXISTS (
              select  
                  subq_3.c3 as c0, 
                  53 as c1, 
                  ref_11.c0 as c2, 
                  ref_10.c1 as c3, 
                  ref_10.c1 as c4, 
                  subq_3.c6 as c5, 
                  ref_12.c8 as c6, 
                  subq_3.c4 as c7, 
                  ref_10.c1 as c8, 
                  ref_12.c8 as c9, 
                  subq_3.c3 as c10, 
                  subq_3.c7 as c11, 
                  ref_11.c0 as c12, 
                  ref_10.c0 as c13, 
                  ref_11.c0 as c14, 
                  ref_12.c3 as c15, 
                  subq_3.c0 as c16, 
                  ref_11.c1 as c17
                from 
                  jennifer_0 as ref_12
                where ref_12.c5 >=
-- 113734352
 subq_3.c6)) 
            and ((subq_3.c2 =
-- 1414242453
 subq_3.c2) 
              and (subq_3.c3 >
-- 387485478
 cast(null as DOUBLE))))
      right join jennifer_2 as ref_13
      on (subq_3.c2 <>
-- 1214259954
 subq_3.c3)
  where subq_3.c1 >
-- 387485478
 ref_13.c0
