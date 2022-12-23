WITH 
jennifer_0 AS (select  
    case when (cast(null as DOUBLE) LIKE
-- 1243128425
 subq_0.c1) 
        or (subq_0.c1 LIKE
-- 1371195941
 subq_0.c0) then subq_0.c2 else subq_0.c2 end
       as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_1.student_id2 as c2
        from 
          students as ref_0
            inner join students as ref_1
            on ((1<>1))
        where (ref_0.student_id <=
-- 940694003
 ref_1.student_id) 
          or ((cast(null as DOUBLE) MOD
-- 203684112
 ref_0.student_id) 
            and (ref_1.student_id >=
-- 869635587
 ref_0.student_id))) as subq_0
  where ((subq_0.c0 is not NULL) 
      and (subq_0.c0 >=
-- 869635587
 subq_0.c0)) 
    and (cast(coalesce(subq_0.c0,
        subq_0.c0) as DOUBLE) MOD
-- 203684112
 subq_0.c0)), 

jennifer_1 AS (select  
    subq_1.c5 as c0, 
    subq_1.c4 as c1, 
    subq_1.c5 as c2, 
    subq_1.c6 as c3
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id as c7, 
          case when (EXISTS (
                select  
                    ref_3.student_id as c0, 
                    ref_2.student_id as c1, 
                    ref_3.student_id as c2, 
                    ref_2.student_id as c3, 
                    ref_2.student_id as c4, 
                    ref_3.student_id as c5, 
                    ref_2.student_id2 as c6, 
                    ref_3.student_id as c7
                  from 
                    students as ref_3
                  where ref_3.student_id2 LIKE
-- 1233530952
 ref_2.student_id2)) 
              or (ref_2.student_id !=
-- 1668794409
 ref_2.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             as c8
        from 
          students as ref_2
        where (1<>1)) as subq_1
  where EXISTS (
    select  
        ref_4.student_id2 as c0, 
        subq_1.c1 as c1, 
        subq_1.c6 as c2, 
        ref_4.student_id2 as c3, 
        subq_1.c1 as c4, 
        subq_1.c7 as c5, 
        ref_4.student_id2 as c6, 
        ref_4.student_id2 as c7, 
        cast(coalesce(ref_4.student_id,
          (select student_id from students)
            ) as DOUBLE) as c8, 
        ref_4.student_id as c9, 
        ref_4.student_id as c10, 
        case when ref_4.student_id !=
-- 1668794409
 ref_4.student_id then subq_1.c7 else subq_1.c7 end
           as c11, 
        subq_1.c6 as c12, 
        subq_1.c5 as c13, 
        subq_1.c4 as c14, 
        cast(nullif(subq_1.c1,
          subq_1.c4) as DOUBLE) as c15, 
        subq_1.c8 as c16, 
        ref_4.student_id as c17, 
        subq_1.c5 as c18, 
        subq_1.c2 as c19, 
        subq_1.c7 as c20, 
        ref_4.student_id as c21, 
        ref_4.student_id as c22
      from 
        students as ref_4
      where EXISTS (
        select  
            ref_4.student_id as c0, 
            ref_7.student_id as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id2 as c3
          from 
            students as ref_5
                right join students as ref_6
                on ((1=1))
              inner join students as ref_7
                inner join students as ref_8
                on (ref_7.student_id = ref_8.student_id )
              on ((select student_id from students)
                     is not NULL)
          where subq_1.c5 <>
-- 427107603
 subq_1.c8))), 

jennifer_2 AS (select  
    subq_2.c2 as c0, 
    58 as c1, 
    29 as c2, 
    subq_2.c2 as c3
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id2 as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4
        from 
          students as ref_9
        where ref_9.student_id LIKE
-- 1075156181
 ref_9.student_id) as subq_2
  where subq_2.c0 !=
-- 1668794409
 subq_2.c1)
select  
    ref_10.student_id as c0, 
    ref_13.student_id as c1, 
    case when ref_16.c2 <=
-- 940694003
 ref_16.c0 then subq_3.c0 else subq_3.c0 end
       as c2, 
    case when (1=1) then ref_12.student_id2 else ref_12.student_id2 end
       as c3, 
    ref_15.c0 as c4, 
    subq_3.c0 as c5, 
    ref_13.student_id2 as c6, 
    (select student_id2 from students)
       as c7, 
    3 as c8, 
    ref_13.student_id2 as c9, 
    subq_3.c0 as c10, 
    ref_12.student_id2 as c11, 
    subq_3.c0 as c12, 
    51 as c13, 
    ref_14.c0 as c14, 
    ref_16.c0 as c15, 
    subq_3.c0 as c16, 
    ref_13.student_id as c17, 
    56 as c18, 
    31 as c19, 
    ref_10.student_id2 as c20, 
    84 as c21, 
    subq_3.c0 as c22, 
    ref_16.c3 as c23, 
    subq_3.c0 as c24, 
    ref_15.c0 as c25, 
    ref_13.student_id2 as c26, 
    subq_3.c0 as c27, 
    ref_14.c0 as c28, 
    89 as c29, 
    13 as c30, 
    ref_16.c0 as c31, 
    ref_14.c0 as c32, 
    ref_13.student_id2 as c33, 
    ref_12.student_id as c34, 
    ref_16.c1 as c35, 
    ref_12.student_id2 as c36, 
    ref_13.student_id as c37, 
    (select student_id2 from students)
       as c38, 
    ref_10.student_id2 as c39, 
    ref_13.student_id as c40, 
    case when ((((1=1)) 
            or (((1=1)) 
              or (ref_13.student_id >=
-- 869635587
 ref_16.c0))) 
          or (cast(null as DOUBLE) <
-- 1794027639
 ref_13.student_id)) 
        and (EXISTS (
          select  
              ref_13.student_id2 as c0, 
              ref_10.student_id as c1
            from 
              students as ref_17
            where ref_12.student_id !=
-- 1668794409
 ref_10.student_id)) then case when (1<>1) then ref_12.student_id2 else ref_12.student_id2 end
         else case when (1<>1) then ref_12.student_id2 else ref_12.student_id2 end
         end
       as c41, 
    ref_14.c0 as c42, 
    cast(coalesce(ref_16.c3,
      CONCAT
-- 509643566
(
        cast(ref_15.c0 as TEXT),
        cast(ref_10.student_id2 as TEXT))) as TEXT) as c43, 
    ref_16.c2 as c44, 
    ref_12.student_id2 as c45, 
    ref_16.c1 as c46, 
    subq_3.c0 as c47, 
    ref_13.student_id2 as c48, 
    ref_10.student_id as c49
  from 
    students as ref_10
        inner join (select  
                ref_11.c1 as c0
              from 
                jennifer_2 as ref_11
              where (select student_id from students)
                   <>
-- 427107603
 cast(null as DOUBLE)) as subq_3
          inner join students as ref_12
          on ((ref_12.student_id2 LIKE
-- 1233530952
 ref_12.student_id2) 
              and ((1=1)))
        on (ref_10.student_id <
-- 1794027639
 ref_10.student_id)
      right join students as ref_13
            inner join jennifer_0 as ref_14
            on ((1=1))
          inner join jennifer_0 as ref_15
          on (ref_13.student_id2 LIKE
-- 1371195941
 ref_13.student_id)
        left join jennifer_1 as ref_16
        on (ref_13.student_id <
-- 1794027639
 ref_16.c2)
      on (ref_12.student_id = ref_16.c0 )
  where ref_16.c0 <=
-- 940694003
 cast(null as DOUBLE)
