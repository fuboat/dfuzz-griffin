WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_7.student_id as c1, 
    ref_7.student_id2 as c2
  from 
    students as ref_0
        right join (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id as c1
            from 
              students as ref_1
                right join students as ref_2
                on (ref_1.student_id MOD
-- 203684112
 ref_1.student_id)
            where ref_2.student_id =
-- 25314788
 ref_1.student_id) as subq_0
        on (ref_0.student_id = subq_0.c1 )
      inner join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id2 as c3, 
              ref_3.student_id as c4
            from 
              students as ref_3
            where ref_3.student_id >=
-- 869635587
 ref_3.student_id) as subq_1
        inner join students as ref_4
            left join students as ref_5
            on (ref_4.student_id is not NULL)
          left join students as ref_6
            left join students as ref_7
            on (ref_6.student_id LIKE
-- 1243128425
 ref_7.student_id2)
          on (ref_5.student_id MOD
-- 203684112
 ref_5.student_id)
        on (EXISTS (
            select  
                29 as c0, 
                ref_5.student_id2 as c1, 
                ref_8.student_id2 as c2, 
                ref_8.student_id2 as c3, 
                ref_5.student_id2 as c4, 
                ref_4.student_id2 as c5
              from 
                students as ref_8
              where ref_4.student_id <=
-- 940694003
 subq_1.c4))
      on (cast(null as DOUBLE) >
-- 1262129793
 ref_7.student_id)
  where (subq_1.c2 LIKE
-- 1243128425
 ref_7.student_id2) 
    and (cast(coalesce(ref_4.student_id,
        subq_1.c2) as DOUBLE) MOD
-- 203684112
 ref_5.student_id)), 

jennifer_1 AS (select  
    subq_2.c1 as c0
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1
        from 
          students as ref_9
        where ref_9.student_id >=
-- 869635587
 CONCAT_WS
-- 845571192
(
            cast(ref_9.student_id2 as TEXT),
            cast(ref_9.student_id2 as TEXT))) as subq_2
  where EXISTS (
    select  
        case when subq_3.c1 MOD
-- 203684112
 subq_3.c1 then subq_2.c0 else subq_2.c0 end
           as c0, 
        ref_10.student_id as c1, 
        ref_10.student_id2 as c2, 
        subq_2.c1 as c3, 
        ref_10.student_id as c4, 
        cast(nullif(ref_10.student_id,
          ref_10.student_id) as DOUBLE) as c5, 
        64 as c6, 
        subq_3.c3 as c7
      from 
        students as ref_10
          inner join (select  
                subq_2.c1 as c0, 
                ref_11.student_id as c1, 
                subq_2.c1 as c2, 
                subq_2.c1 as c3
              from 
                students as ref_11
              where ref_11.student_id2 LIKE
-- 1371195941
 ref_11.student_id) as subq_3
          on (EXISTS (
              select  
                  ref_12.student_id2 as c0, 
                  ref_10.student_id2 as c1, 
                  ref_10.student_id2 as c2, 
                  ref_10.student_id2 as c3, 
                  ref_12.student_id2 as c4, 
                  ref_10.student_id2 as c5, 
                  subq_3.c3 as c6, 
                  ref_10.student_id as c7, 
                  ref_10.student_id2 as c8, 
                  subq_3.c0 as c9, 
                  subq_3.c1 as c10, 
                  ref_12.student_id2 as c11, 
                  ref_10.student_id as c12, 
                  subq_2.c0 as c13, 
                  subq_2.c0 as c14, 
                  22 as c15
                from 
                  students as ref_12
                where (1=1)))
      where subq_3.c1 !=
-- 1668794409
 subq_3.c2)), 

jennifer_2 AS (select  
    ref_16.student_id as c0, 
    subq_4.c0 as c1, 
    ref_16.student_id2 as c2, 
    case when ref_13.student_id LIKE
-- 1075156181
 ref_13.student_id then subq_4.c0 else subq_4.c0 end
       as c3, 
    (select student_id from students)
       as c4, 
    76 as c5, 
    subq_4.c0 as c6
  from 
    students as ref_13
        inner join (select  
              ref_15.student_id2 as c0
            from 
              students as ref_14
                right join students as ref_15
                on (((((ref_14.student_id >=
-- 869635587
 ref_15.student_id) 
                          and (57 is not NULL)) 
                        and (ref_15.student_id !=
-- 1668794409
 ref_15.student_id)) 
                      or (ref_15.student_id2 is NULL)) 
                    or (ref_15.student_id is not NULL))
            where ((select student_id from students)
                   <>
-- 427107603
 ref_15.student_id) 
              and (cast(null as DOUBLE) LIKE
-- 1075156181
 cast(null as DOUBLE))) as subq_4
        on (ref_13.student_id <>
-- 427107603
 ref_13.student_id)
      inner join students as ref_16
      on ((select student_id from students)
             !=
-- 1668794409
 ref_16.student_id)
  where subq_4.c0 is not NULL), 

jennifer_3 AS (select  
    subq_5.c2 as c0, 
    subq_5.c2 as c1
  from 
    (select  
          ref_19.student_id as c0, 
          ref_19.student_id as c1, 
          (select student_id from students)
             as c2, 
          case when EXISTS (
              select  
                  ref_21.student_id as c0, 
                  ref_18.student_id as c1, 
                  ref_18.student_id2 as c2, 
                  51 as c3, 
                  ref_17.student_id as c4, 
                  ref_20.student_id2 as c5, 
                  ref_20.student_id2 as c6
                from 
                  students as ref_21
                where (ref_19.student_id LIKE
-- 1243128425
 ref_21.student_id2) 
                  and ((ref_19.student_id LIKE
-- 1243128425
 ref_17.student_id2) 
                    or (((1<>1)) 
                      or ((1<>1))))) then ref_17.student_id else ref_17.student_id end
             as c3
        from 
          students as ref_17
            inner join students as ref_18
              inner join students as ref_19
                inner join students as ref_20
                on ((ref_19.student_id2 LIKE
-- 1371195941
 ref_19.student_id) 
                    and ((1=1)))
              on (ref_18.student_id >=
-- 869635587
 ref_19.student_id)
            on (ref_17.student_id <
-- 1794027639
 ref_17.student_id)
        where EXISTS (
          select  
              ref_17.student_id2 as c0, 
              (select student_id from students)
                 as c1, 
              ref_20.student_id2 as c2, 
              ref_22.student_id2 as c3, 
              ref_17.student_id as c4, 
              ref_20.student_id as c5
            from 
              students as ref_22
            where ref_20.student_id <>
-- 427107603
 ref_19.student_id)) as subq_5
  where EXISTS (
    select  
        subq_6.c0 as c0
      from 
        (select  
              subq_5.c0 as c0
            from 
              students as ref_23
                right join students as ref_24
                on (ref_23.student_id <
-- 1794027639
 subq_5.c3)
            where (subq_5.c3 ==
-- 1299707540
 subq_5.c2) 
              and (ref_23.student_id2 is NULL)) as subq_6
      where subq_5.c3 is NULL)), 

jennifer_4 AS (select  
    subq_7.c4 as c0, 
    89 as c1, 
    subq_7.c1 as c2, 
    subq_7.c4 as c3, 
    subq_7.c1 as c4
  from 
    (select  
          ref_25.student_id2 as c0, 
          ref_25.student_id as c1, 
          ref_25.student_id as c2, 
          ref_25.student_id2 as c3, 
          ref_25.student_id2 as c4, 
          ref_25.student_id2 as c5, 
          ref_25.student_id as c6, 
          ref_25.student_id2 as c7, 
          ref_25.student_id as c8
        from 
          students as ref_25
        where ref_25.student_id >
-- 1262129793
 ref_25.student_id) as subq_7
  where 97 is not NULL)
select  
    subq_8.c2 as c0, 
    subq_8.c0 as c1, 
    subq_8.c2 as c2, 
    subq_8.c3 as c3, 
    subq_8.c3 as c4, 
    (select student_id2 from students)
       as c5, 
    subq_8.c2 as c6, 
    (select student_id2 from students)
       as c7
  from 
    (select  
          ref_26.student_id2 as c0, 
          ref_28.c2 as c1, 
          ref_27.student_id2 as c2, 
          ref_26.student_id as c3
        from 
          students as ref_26
              right join students as ref_27
              on ((1=1))
            left join jennifer_0 as ref_28
              inner join jennifer_3 as ref_29
              on (ref_29.c1 <=
-- 940694003
 ref_29.c1)
            on (ref_26.student_id = ref_28.c1 )
        where (1<>1)) as subq_8
  where subq_8.c3 <
-- 1794027639
 INSTR
-- 1189852888
(
      cast(subq_8.c0 as TEXT),
      cast(subq_8.c2 as TEXT))
