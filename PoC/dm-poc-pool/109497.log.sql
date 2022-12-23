WITH 
jennifer_0 AS (select  
    LTRIM
-- 1695302120
(
      cast(ref_3.student_id as DOUBLE),
      cast(ref_5.student_id2 as TEXT)) as c0, 
    subq_1.c5 as c1
  from 
    (select  
            ref_1.student_id as c0
          from 
            students as ref_0
                right join students as ref_1
                on (ref_0.student_id <>
-- 427107603
 ref_1.student_id)
              inner join students as ref_2
              on ((1<>1))
          where ref_2.student_id >
-- 1262129793
 ref_2.student_id) as subq_0
      inner join students as ref_3
          right join students as ref_4
              left join students as ref_5
                inner join students as ref_6
                on ((select student_id from students)
                       is NULL)
              on (ref_4.student_id2 LIKE
-- 1233530952
 ref_4.student_id2)
            right join students as ref_7
            on ((1=1))
          on (EXISTS (
              select  
                  ref_6.student_id2 as c0, 
                  ref_6.student_id as c1, 
                  ref_8.student_id2 as c2, 
                  ref_6.student_id2 as c3, 
                  ref_6.student_id as c4, 
                  ref_4.student_id2 as c5, 
                  97 as c6
                from 
                  students as ref_8
                where (select student_id from students)
                     <>
-- 427107603
 ref_6.student_id))
        inner join (select  
              ref_9.student_id as c0, 
              ref_9.student_id2 as c1, 
              ref_9.student_id as c2, 
              89 as c3, 
              ref_9.student_id2 as c4, 
              ref_9.student_id2 as c5, 
              ref_9.student_id as c6, 
              ref_9.student_id2 as c7, 
              ref_9.student_id as c8, 
              (select student_id2 from students)
                 as c9, 
              ref_9.student_id2 as c10, 
              ref_9.student_id2 as c11, 
              ref_9.student_id2 as c12
            from 
              students as ref_9
            where ref_9.student_id <>
-- 427107603
 ref_9.student_id) as subq_1
        on ((1=1))
      on (subq_1.c6 >=
-- 869635587
 subq_1.c6)
  where ref_4.student_id is NULL), 

jennifer_1 AS (select  
    subq_2.c2 as c0
  from 
    (select  
          ref_10.student_id as c0, 
          ref_10.student_id as c1, 
          99 as c2, 
          ref_10.student_id2 as c3
        from 
          students as ref_10
        where (ref_10.student_id <>
-- 427107603
 ref_10.student_id) 
          and ((1<>1))) as subq_2
  where subq_2.c1 =
-- 25314788
 subq_2.c0), 

jennifer_2 AS (select  
    subq_3.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_11.student_id2 as c0, 
                  6 as c1, 
                  ref_12.student_id2 as c2, 
                  ref_11.student_id2 as c3, 
                  ref_12.student_id as c4, 
                  ref_11.student_id2 as c5
                from 
                  students as ref_12
                where (ref_11.student_id2 LIKE
-- 1233530952
 ref_12.student_id2) 
                  and ((ref_11.student_id2 LIKE
-- 1233530952
 ref_12.student_id2) 
                    or (ref_11.student_id >=
-- 869635587
 (select student_id from students)
                        ))) then ref_11.student_id2 else ref_11.student_id2 end
             as c0, 
          (select student_id from students)
             as c1, 
          ref_11.student_id as c2
        from 
          students as ref_11
        where (ref_11.student_id LIKE
-- 1243128425
 ref_11.student_id2) 
          or ((select student_id from students)
               MOD
-- 203684112
 ref_11.student_id)) as subq_3
  where (((subq_3.c1 is not NULL) 
        or ((subq_3.c1 is not NULL) 
          or (EXISTS (
            select  
                subq_3.c0 as c0, 
                subq_3.c2 as c1, 
                subq_3.c2 as c2, 
                ref_13.student_id as c3, 
                subq_3.c1 as c4, 
                subq_3.c0 as c5, 
                subq_3.c0 as c6, 
                ref_13.student_id as c7, 
                ref_13.student_id2 as c8, 
                ref_13.student_id2 as c9, 
                subq_3.c1 as c10, 
                ref_13.student_id as c11
              from 
                students as ref_13
              where (ref_13.student_id2 is NULL) 
                and (subq_3.c0 LIKE
-- 1371195941
 subq_3.c1))))) 
      or (subq_3.c2 MOD
-- 203684112
 subq_3.c1)) 
    and (EXISTS (
      select  
          ref_14.student_id as c0, 
          ref_14.student_id2 as c1, 
          ref_14.student_id as c2, 
          (select student_id from students)
             as c3, 
          subq_3.c1 as c4, 
          ref_14.student_id as c5, 
          ref_14.student_id as c6, 
          subq_3.c0 as c7, 
          subq_3.c2 as c8, 
          (select student_id2 from students)
             as c9, 
          subq_3.c2 as c10, 
          ref_14.student_id as c11, 
          subq_3.c0 as c12, 
          ref_14.student_id2 as c13, 
          (select student_id2 from students)
             as c14, 
          ref_14.student_id as c15
        from 
          students as ref_14
        where subq_3.c0 is not NULL)))
select  
    subq_4.c0 as c0, 
    subq_4.c1 as c1, 
    case when (select student_id from students)
           <
-- 1794027639
 (select student_id from students)
           then subq_4.c2 else subq_4.c2 end
       as c2, 
    subq_4.c0 as c3, 
    subq_4.c2 as c4, 
    subq_4.c0 as c5, 
    subq_4.c2 as c6
  from 
    (select  
          ref_15.c0 as c0, 
          ref_17.c1 as c1, 
          ref_15.c0 as c2
        from 
          jennifer_2 as ref_15
              left join jennifer_2 as ref_16
              on ((cast(null as DOUBLE) MOD
-- 203684112
 cast(null as DOUBLE)) 
                  and ((ref_15.c0 LIKE
-- 1371195941
 cast(null as DOUBLE)) 
                    and (cast(null as DOUBLE) MOD
-- 203684112
 (select student_id from students)
                        )))
            inner join jennifer_0 as ref_17
                left join students as ref_18
                on (ref_18.student_id <=
-- 940694003
 cast(null as DOUBLE))
              inner join jennifer_0 as ref_19
              on (ref_18.student_id2 is NULL)
            on (ref_15.c0 = ref_17.c0 )
        where ref_18.student_id !=
-- 1668794409
 ref_18.student_id) as subq_4
  where ((case when (select student_id from students)
               =
-- 25314788
 cast(null as DOUBLE) then (select student_id from students)
             else (select student_id from students)
             end
           LIKE
-- 1243128425
 subq_4.c2) 
      and (case when EXISTS (
            select  
                ref_20.c0 as c0, 
                subq_4.c0 as c1, 
                ref_20.c0 as c2
              from 
                jennifer_1 as ref_20
              where (select student_id from students)
                   >
-- 1262129793
 cast(null as DOUBLE)) then subq_4.c0 else subq_4.c0 end
           LIKE
-- 1371195941
 LEAST
-- 1675439379
(
          cast((select student_id from students)
             as DOUBLE)))) 
    and (((1<>1)) 
      and (subq_4.c1 is NULL))
