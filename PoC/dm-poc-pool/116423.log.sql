WITH 
jennifer_0 AS (select  
    case when subq_0.c2 is not NULL then subq_0.c12 else subq_0.c12 end
       as c0, 
    subq_0.c21 as c1, 
    LCASE
-- 167793078
(
      cast(subq_0.c1 as TEXT)) as c2, 
    subq_0.c12 as c3, 
    subq_0.c13 as c4, 
    subq_0.c21 as c5, 
    subq_0.c4 as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0
                from 
                  students as ref_2
                where ref_0.student_id !=
-- 757950880
 ref_1.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c2, 
          ref_1.student_id as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_1.student_id2 as c8, 
          88 as c9, 
          ref_0.student_id as c10, 
          (select student_id from students)
             as c11, 
          ref_1.student_id2 as c12, 
          ref_1.student_id2 as c13, 
          ref_1.student_id as c14, 
          ref_1.student_id2 as c15, 
          ref_1.student_id as c16, 
          ref_0.student_id as c17, 
          58 as c18, 
          case when (ref_0.student_id2 is NULL) 
              and (EXISTS (
                select  
                    ref_1.student_id2 as c0
                  from 
                    students as ref_3
                  where (ref_0.student_id2 LIKE
-- 656184096
 cast(null as DOUBLE)) 
                    or (ref_1.student_id LIKE
-- 610645107
 ref_3.student_id2))) then ref_0.student_id else ref_0.student_id end
             as c19, 
          ref_0.student_id2 as c20, 
          ref_1.student_id as c21, 
          ref_0.student_id as c22, 
          ref_0.student_id as c23
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id >
-- 976668784
 ref_0.student_id)
        where ref_1.student_id ==
-- 158535326
 ref_1.student_id) as subq_0
  where (EXISTS (
      select  
          subq_0.c15 as c0, 
          subq_0.c0 as c1, 
          86 as c2, 
          subq_0.c19 as c3
        from 
          students as ref_4
        where ref_4.student_id is not NULL)) 
    or (subq_0.c19 <
-- 891528784
 subq_0.c5)), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    ref_5.student_id2 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_6.student_id2 as c3, 
    ref_5.student_id as c4, 
    ref_5.student_id2 as c5
  from 
    students as ref_5
      inner join students as ref_6
          left join students as ref_7
          on (ref_6.student_id = ref_7.student_id )
        inner join students as ref_8
        on ((select student_id from students)
               <
-- 891528784
 cast(null as DOUBLE))
      on (ref_8.student_id ==
-- 158535326
 (select student_id from students)
            )
  where (cast(coalesce(ref_8.student_id,
        ref_7.student_id) as DOUBLE) <>
-- 1026201114
 ref_8.student_id) 
    or ((ExtractValue
-- 604303818
(
          cast(ref_8.student_id2 as TEXT),
          cast(ref_6.student_id as DOUBLE)) LIKE
-- 656184096
 ref_7.student_id) 
      or (EXISTS (
        select  
            ref_6.student_id as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_7.student_id as c4, 
            ref_9.student_id2 as c5, 
            ref_7.student_id2 as c6, 
            ref_7.student_id2 as c7
          from 
            students as ref_9
          where (((((1=1)) 
                  or ((ref_9.student_id =
-- 47830643
 ref_9.student_id) 
                    and (cast(null as DOUBLE) ==
-- 158535326
 ref_9.student_id))) 
                or ((ref_5.student_id =
-- 47830643
 ref_8.student_id) 
                  or ((1=1)))) 
              and ((1<>1))) 
            or ((ref_8.student_id is not NULL) 
              and (ref_8.student_id MOD
-- 1405097218
 ref_6.student_id))))))
select  
    cast(coalesce(subq_1.c4,
      subq_1.c4) as DOUBLE) as c0, 
    subq_1.c4 as c1, 
    DIFFERENCE
-- 80869451
(
      cast(case when EXISTS (
          select  
              subq_1.c3 as c0, 
              ref_14.student_id2 as c1, 
              subq_1.c4 as c2, 
              subq_1.c3 as c3, 
              ref_14.student_id2 as c4, 
              ref_14.student_id2 as c5, 
              ref_14.student_id as c6
            from 
              students as ref_14
            where (1<>1)) then subq_1.c4 else subq_1.c4 end
         as DOUBLE),
      cast(subq_1.c1 as DOUBLE)) as c2, 
    subq_1.c3 as c3, 
    subq_1.c4 as c4, 
    case when subq_1.c1 <>
-- 1026201114
 subq_1.c4 then subq_1.c2 else subq_1.c2 end
       as c5, 
    subq_1.c0 as c6, 
    (select student_id from students)
       as c7, 
    subq_1.c3 as c8
  from 
    (select  
          ref_13.c2 as c0, 
          ref_13.c5 as c1, 
          ref_12.student_id2 as c2, 
          case when (ref_11.c5 !=
-- 757950880
 ref_13.c5) 
              or (((1=1)) 
                or (((ref_13.c0 is not NULL) 
                    and ((select student_id from students)
                         <
-- 891528784
 ref_11.c1)) 
                  or (ref_10.student_id !=
-- 757950880
 ref_11.c6))) then ref_11.c3 else ref_11.c3 end
             as c3, 
          ref_12.student_id as c4, 
          ref_13.c2 as c5
        from 
          students as ref_10
              inner join jennifer_0 as ref_11
                left join students as ref_12
                on (cast(null as TEXT) LIKE
-- 1255251761
 ref_11.c4)
              on ((ref_11.c1 <=
-- 2087770711
 ref_10.student_id) 
                  or (ref_12.student_id <
-- 891528784
 ref_11.c1))
            inner join jennifer_0 as ref_13
            on (ref_11.c5 = ref_13.c1 )
        where CONCAT
-- 358854042
(
            cast(ref_13.c2 as TEXT),
            cast(ref_12.student_id as DOUBLE)) =
-- 47830643
 ref_11.c6) as subq_1
  where subq_1.c4 >
-- 976668784
 subq_1.c1
