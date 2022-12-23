WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    LTRIM
-- 1725868784
(
      cast(subq_0.c0 as DOUBLE),
      cast(case when ((1<>1)) 
          or (subq_0.c1 <
-- 1542106687
 subq_0.c0) then case when subq_0.c1 >
-- 1281957436
 subq_0.c1 then cast(null as TEXT) else cast(null as TEXT) end
           else case when subq_0.c1 >
-- 1281957436
 subq_0.c1 then cast(null as TEXT) else cast(null as TEXT) end
           end
         as TEXT)) as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    (select student_id2 from students)
       as c7, 
    subq_0.c1 as c8
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1712268428
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0, 
          cast(coalesce(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c1
        from 
          students as ref_0
        where (ref_0.student_id =
-- 966488613
 ref_0.student_id) 
          or ((1<>1))) as subq_0
  where ((case when (select student_id2 from students)
               LIKE
-- 1932874974
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
           <>
-- 336728279
 subq_0.c0) 
      or (((select student_id2 from students)
             LIKE
-- 1932874974
 ISDATE
-- 1324901554
(
            cast(subq_0.c0 as DOUBLE))) 
        or (EXISTS (
          select  
              subq_0.c0 as c0, 
              subq_0.c0 as c1, 
              subq_0.c1 as c2, 
              ref_2.student_id as c3, 
              subq_0.c0 as c4, 
              subq_0.c1 as c5, 
              ref_2.student_id as c6, 
              subq_0.c1 as c7, 
              ref_2.student_id2 as c8, 
              subq_0.c0 as c9, 
              ref_2.student_id2 as c10, 
              ref_2.student_id as c11, 
              subq_0.c1 as c12, 
              ref_2.student_id as c13, 
              ref_2.student_id as c14
            from 
              students as ref_2
            where ref_2.student_id <=
-- 813592586
 subq_0.c0)))) 
    and ((1=1))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c5 as c2
  from 
    (select  
          ref_7.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_6.student_id2 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_7.student_id2 as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          ref_7.student_id as c7, 
          ref_4.student_id2 as c8, 
          ref_7.student_id2 as c9, 
          ref_7.student_id2 as c10, 
          ref_3.student_id2 as c11
        from 
          students as ref_3
              inner join students as ref_4
                right join students as ref_5
                  inner join students as ref_6
                  on (ref_5.student_id <
-- 1542106687
 ref_6.student_id)
                on ((ref_5.student_id <
-- 1542106687
 ref_5.student_id) 
                    or (ref_5.student_id is not NULL))
              on (ref_6.student_id LIKE
-- 1712268428
 ref_3.student_id2)
            inner join students as ref_7
            on ((1=1))
        where ref_6.student_id =
-- 966488613
 ref_5.student_id) as subq_1
  where subq_1.c8 LIKE
-- 1932874974
 subq_1.c0), 

jennifer_2 AS (select  
    ref_8.student_id as c0, 
    ref_8.student_id2 as c1, 
    ref_8.student_id2 as c2, 
    ref_8.student_id as c3, 
    ref_8.student_id2 as c4, 
    LTRIM
-- 1767405991
(
      cast(ref_8.student_id2 as TEXT),
      cast(ref_8.student_id as DOUBLE)) as c5
  from 
    students as ref_8
  where ref_8.student_id is NULL), 

jennifer_3 AS (select  
    ref_9.student_id as c0, 
    ref_9.student_id as c1, 
    ref_9.student_id as c2, 
    10 as c3, 
    ref_9.student_id as c4, 
    ref_9.student_id2 as c5, 
    ref_9.student_id2 as c6, 
    cast(coalesce(ref_9.student_id,
      cast(null as DOUBLE)) as DOUBLE) as c7, 
    ref_9.student_id2 as c8, 
    (select student_id2 from students)
       as c9, 
    ref_9.student_id as c10, 
    ref_9.student_id as c11, 
    cast(coalesce(ref_9.student_id2,
      ref_9.student_id2) as TEXT) as c12, 
    cast(coalesce(ref_9.student_id2,
      ref_9.student_id2) as TEXT) as c13, 
    ref_9.student_id2 as c14, 
    ref_9.student_id as c15, 
    ref_9.student_id as c16, 
    ref_9.student_id2 as c17, 
    case when ((ref_9.student_id <=
-- 813592586
 ref_9.student_id) 
          or (ref_9.student_id !=
-- 1591776790
 ref_9.student_id)) 
        and (ref_9.student_id !=
-- 1591776790
 ref_9.student_id) then ref_9.student_id else ref_9.student_id end
       as c18, 
    ref_9.student_id2 as c19, 
    cast(nullif(ref_9.student_id,
      ref_9.student_id) as DOUBLE) as c20, 
    REGEXP_SUBSTR
-- 1688622591
(
      cast(ref_9.student_id2 as TEXT),
      cast(ref_9.student_id2 as TEXT)) as c21
  from 
    students as ref_9
  where EXISTS (
    select  
        ref_9.student_id2 as c0, 
        ref_9.student_id as c1, 
        ref_9.student_id2 as c2, 
        ref_10.student_id as c3, 
        ref_11.student_id2 as c4, 
        ref_10.student_id as c5, 
        ref_11.student_id as c6, 
        ref_10.student_id2 as c7
      from 
        students as ref_10
          left join students as ref_11
          on (ref_11.student_id <>
-- 336728279
 ref_10.student_id)
      where ref_9.student_id >
-- 1281957436
 ref_9.student_id))
select  
    ref_15.student_id2 as c0, 
    ref_15.student_id as c1, 
    ref_14.c2 as c2
  from 
    students as ref_12
        left join jennifer_0 as ref_13
        on (ref_12.student_id = ref_13.c0 )
      left join jennifer_0 as ref_14
                left join students as ref_15
                on (ref_14.c3 LIKE
-- 1648609
 ref_14.c8)
              inner join jennifer_0 as ref_16
              on (ref_15.student_id2 is not NULL)
            inner join jennifer_0 as ref_17
            on (ref_14.c3 >=
-- 701807124
 ref_14.c6)
          left join students as ref_18
          on ((1<>1))
        inner join students as ref_19
        on (ref_14.c4 >
-- 1281957436
 ref_17.c5)
      on (cast(null as DOUBLE) !=
-- 1591776790
 ref_18.student_id)
  where ref_17.c3 MOD
-- 408671759
 (select student_id from students)
      
