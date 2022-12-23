WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          (select student_id2 from students)
             as c0
        from 
          students as ref_0
            right join students as ref_1
                left join students as ref_2
                on ((ref_1.student_id LIKE
-- 1648609
 ref_2.student_id) 
                    and (EXISTS (
                      select  
                          ref_2.student_id as c0, 
                          ref_3.student_id2 as c1, 
                          ref_2.student_id2 as c2, 
                          ref_1.student_id2 as c3, 
                          ref_2.student_id2 as c4, 
                          ref_2.student_id2 as c5, 
                          ref_1.student_id as c6, 
                          51 as c7, 
                          ref_2.student_id2 as c8
                        from 
                          students as ref_3
                        where ref_1.student_id is NULL)))
              left join students as ref_4
                right join students as ref_5
                on ((1=1))
              on (ref_2.student_id <
-- 1542106687
 ref_2.student_id)
            on (((ref_2.student_id =
-- 966488613
 ref_4.student_id) 
                  or (ref_5.student_id is NULL)) 
                and (ref_1.student_id MOD
-- 408671759
 ref_1.student_id))
        where ref_4.student_id2 is NULL) as subq_0
  where cast(coalesce(subq_0.c0,
      subq_0.c0) as TEXT) is not NULL), 

jennifer_1 AS (select  
    ref_9.student_id2 as c0, 
    ref_9.student_id as c1, 
    case when subq_1.c9 =
-- 966488613
 ref_9.student_id then ref_6.student_id else ref_6.student_id end
       as c2, 
    ref_6.student_id2 as c3
  from 
    students as ref_6
      left join (select  
              ref_8.student_id2 as c0, 
              ref_8.student_id as c1, 
              ref_8.student_id as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_7.student_id2 as c4, 
              ref_7.student_id as c5, 
              ref_7.student_id2 as c6, 
              ref_7.student_id as c7, 
              (select student_id2 from students)
                 as c8, 
              ref_8.student_id as c9
            from 
              students as ref_7
                inner join students as ref_8
                on (cast(null as DOUBLE) <=
-- 813592586
 ref_8.student_id)
            where ref_7.student_id ==
-- 2022337363
 ref_8.student_id) as subq_1
        left join students as ref_9
        on (subq_1.c5 >=
-- 701807124
 ref_9.student_id)
      on (subq_1.c1 <=
-- 813592586
 subq_1.c1)
  where ref_6.student_id LIKE
-- 1648609
 subq_1.c5), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          case when (ref_10.student_id is NULL) 
              and (EXISTS (
                select  
                    ref_11.student_id2 as c0, 
                    (select student_id2 from students)
                       as c1
                  from 
                    students as ref_11
                  where EXISTS (
                    select  
                        ref_11.student_id as c0
                      from 
                        students as ref_12
                      where ref_10.student_id LIKE
-- 1648609
 ref_11.student_id))) then ref_10.student_id2 else ref_10.student_id2 end
             as c0
        from 
          students as ref_10
        where ref_10.student_id is NULL) as subq_2
  where EXISTS (
    select  
        (select student_id2 from students)
           as c0, 
        ref_14.student_id2 as c1, 
        ref_13.student_id2 as c2, 
        cast(nullif(REGEXP_SUBSTR
-- 486577616
(
            cast(ref_13.student_id as DOUBLE),
            cast(ref_13.student_id as DOUBLE)),
          ref_13.student_id2) as TEXT) as c3, 
        subq_2.c0 as c4, 
        (select student_id2 from students)
           as c5, 
        REPLACE
-- 1827723200
(
          cast(subq_2.c0 as TEXT),
          cast(ref_14.student_id2 as TEXT)) as c6, 
        ref_14.student_id as c7, 
        66 as c8
      from 
        students as ref_13
          inner join students as ref_14
          on (ref_14.student_id <
-- 1542106687
 (select student_id from students)
                )
      where EXISTS (
        select  
            ref_14.student_id2 as c0, 
            ref_13.student_id2 as c1, 
            ref_14.student_id as c2, 
            subq_2.c0 as c3, 
            ref_13.student_id2 as c4, 
            subq_2.c0 as c5, 
            subq_2.c0 as c6, 
            ref_15.student_id2 as c7, 
            subq_2.c0 as c8, 
            ref_14.student_id as c9
          from 
            students as ref_15
          where (ref_13.student_id <=
-- 813592586
 ref_13.student_id) 
            and (ref_15.student_id =
-- 966488613
 ref_15.student_id)))), 

jennifer_3 AS (select  
    LOCATE
-- 1120090212
(
      cast(cast(null as TEXT) as TEXT),
      cast(subq_3.c1 as TEXT)) as c0, 
    43 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    cast(coalesce(subq_3.c1,
      subq_3.c1) as TEXT) as c4, 
    subq_3.c1 as c5, 
    subq_3.c2 as c6, 
    subq_3.c1 as c7, 
    subq_3.c1 as c8, 
    FIELD
-- 1423977622
(
      cast(subq_3.c2 as DOUBLE),
      cast(cast(coalesce(subq_3.c2,
        subq_3.c2) as DOUBLE) as DOUBLE)) as c9, 
    subq_3.c1 as c10, 
    subq_3.c0 as c11, 
    subq_3.c0 as c12, 
    subq_3.c1 as c13, 
    subq_3.c1 as c14, 
    subq_3.c2 as c15, 
    subq_3.c0 as c16, 
    subq_3.c2 as c17, 
    subq_3.c0 as c18, 
    (select student_id2 from students)
       as c19
  from 
    (select  
          UNHEX
-- 394062426
(
            cast(ref_16.student_id2 as TEXT)) as c0, 
          ref_16.student_id2 as c1, 
          ref_16.student_id as c2
        from 
          students as ref_16
        where ref_16.student_id ==
-- 2022337363
 ref_16.student_id) as subq_3
  where (subq_3.c2 >
-- 1281957436
 subq_3.c2) 
    or ((subq_3.c2 <>
-- 336728279
 subq_3.c2) 
      and (subq_3.c0 is not NULL)))
select  
    subq_4.c3 as c0, 
    case when subq_4.c3 MOD
-- 408671759
 subq_4.c3 then case when cast(null as DOUBLE) <
-- 1542106687
 subq_4.c4 then subq_4.c7 else subq_4.c7 end
         else case when cast(null as DOUBLE) <
-- 1542106687
 subq_4.c4 then subq_4.c7 else subq_4.c7 end
         end
       as c1
  from 
    (select  
          ref_17.student_id2 as c0, 
          4 as c1, 
          cast(nullif(ref_17.student_id,
            ref_17.student_id) as DOUBLE) as c2, 
          ref_17.student_id as c3, 
          ref_17.student_id as c4, 
          ref_17.student_id2 as c5, 
          ref_17.student_id as c6, 
          ref_17.student_id as c7, 
          ref_17.student_id2 as c8
        from 
          students as ref_17
        where ref_17.student_id >=
-- 701807124
 ref_17.student_id) as subq_4
  where (EXISTS (
      select  
          ref_18.c0 as c0, 
          30 as c1, 
          ref_18.c1 as c2, 
          ref_18.c2 as c3, 
          ref_18.c0 as c4, 
          ref_18.c1 as c5, 
          subq_4.c7 as c6, 
          subq_4.c1 as c7
        from 
          jennifer_2 as ref_18
        where EXISTS (
          select  
              ref_20.student_id2 as c0, 
              ref_20.student_id as c1
            from 
              students as ref_19
                right join students as ref_20
                on (subq_4.c7 =
-- 966488613
 subq_4.c7)
            where (1<>1)))) 
    or ((subq_4.c6 <
-- 1542106687
 subq_4.c2) 
      or ((subq_4.c2 is NULL) 
        and (subq_4.c0 LIKE
-- 1932874974
 subq_4.c3)))
