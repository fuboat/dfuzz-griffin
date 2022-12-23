WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c3 as c1, 
    cast(coalesce(subq_0.c3,
      cast(null as DOUBLE)) as DOUBLE) as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          case when (((EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_0.student_id2 as c1, 
                        ref_1.student_id2 as c2, 
                        ref_0.student_id as c3, 
                        ref_1.student_id2 as c4, 
                        ref_0.student_id as c5, 
                        ref_0.student_id2 as c6, 
                        ref_0.student_id as c7, 
                        ref_1.student_id2 as c8
                      from 
                        students as ref_1
                      where (ref_0.student_id LIKE
-- 1243128425
 ref_1.student_id2) 
                        or ((ref_1.student_id >=
-- 869635587
 ref_1.student_id) 
                          or ((((ref_0.student_id2 LIKE
-- 1371195941
 ref_0.student_id) 
                                or (ref_0.student_id2 is NULL)) 
                              or (ref_1.student_id >
-- 1262129793
 ref_1.student_id)) 
                            or (ref_0.student_id2 LIKE
-- 1233530952
 ref_1.student_id2))))) 
                  and (ref_0.student_id2 is NULL)) 
                or (ref_0.student_id !=
-- 1668794409
 (select student_id from students)
                    )) 
              and (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_2.student_id2 as c1, 
                    ref_0.student_id as c2
                  from 
                    students as ref_2
                  where (ref_2.student_id LIKE
-- 1243128425
 ref_0.student_id2) 
                    or (ref_0.student_id2 is not NULL))) then ref_0.student_id else ref_0.student_id end
             as c3
        from 
          students as ref_0
        where (((ref_0.student_id >=
-- 869635587
 ref_0.student_id) 
              and (((ref_0.student_id2 LIKE
-- 1371195941
 ref_0.student_id) 
                  and (ref_0.student_id ==
-- 1299707540
 ref_0.student_id)) 
                or (ref_0.student_id MOD
-- 203684112
 ref_0.student_id))) 
            or (((1<>1)) 
              or (ref_0.student_id =
-- 25314788
 ref_0.student_id))) 
          or (ref_0.student_id LIKE
-- 1075156181
 ref_0.student_id)) as subq_0
  where case when ((EXISTS (
            select  
                subq_0.c3 as c0, 
                subq_0.c3 as c1, 
                subq_0.c3 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id as c4, 
                subq_0.c2 as c5, 
                subq_0.c2 as c6, 
                ref_3.student_id as c7
              from 
                students as ref_3
              where subq_0.c3 LIKE
-- 1075156181
 subq_0.c1)) 
          and ((((1=1)) 
              or (subq_0.c3 <=
-- 940694003
 cast(null as DOUBLE))) 
            or (subq_0.c0 LIKE
-- 1233530952
 subq_0.c0))) 
        or ((select student_id from students)
             >
-- 1262129793
 subq_0.c1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
       >
-- 1262129793
 case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
      ), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c1 as c3, 
    subq_1.c1 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    21 as c8, 
    case when (1<>1) then subq_1.c0 else subq_1.c0 end
       as c9, 
    subq_1.c0 as c10, 
    subq_1.c0 as c11, 
    subq_1.c0 as c12, 
    subq_1.c1 as c13, 
    subq_1.c1 as c14
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id as c1
        from 
          students as ref_4
        where ((select student_id2 from students)
               LIKE
-- 1371195941
 ref_4.student_id) 
          or ((select student_id from students)
               LIKE
-- 1075156181
 cast(null as DOUBLE))) as subq_1
  where subq_1.c0 LIKE
-- 1371195941
 subq_1.c1), 

jennifer_2 AS (select  
    subq_2.c13 as c0, 
    subq_2.c5 as c1, 
    subq_2.c8 as c2, 
    subq_2.c18 as c3
  from 
    (select  
          ref_5.student_id2 as c0, 
          case when ref_7.student_id <>
-- 427107603
 ref_7.student_id then ref_6.student_id else ref_6.student_id end
             as c1, 
          ref_5.student_id2 as c2, 
          ref_6.student_id as c3, 
          ref_6.student_id2 as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id2 as c6, 
          ref_6.student_id as c7, 
          ref_6.student_id2 as c8, 
          ref_5.student_id as c9, 
          ref_5.student_id2 as c10, 
          ref_6.student_id as c11, 
          ref_7.student_id2 as c12, 
          ref_6.student_id2 as c13, 
          cast(coalesce(ref_6.student_id2,
            (select student_id2 from students)
              ) as TEXT) as c14, 
          ref_7.student_id2 as c15, 
          ref_6.student_id as c16, 
          ref_7.student_id2 as c17, 
          ref_6.student_id2 as c18, 
          ref_6.student_id as c19, 
          ref_7.student_id as c20, 
          ref_7.student_id as c21
        from 
          students as ref_5
            inner join students as ref_6
              left join students as ref_7
              on (ref_7.student_id LIKE
-- 1243128425
 ref_7.student_id2)
            on (ref_5.student_id = ref_6.student_id )
        where (EXISTS (
            select  
                ref_8.student_id as c0, 
                ref_7.student_id as c1, 
                ref_8.student_id as c2, 
                ref_8.student_id2 as c3, 
                (select student_id2 from students)
                   as c4, 
                (select student_id2 from students)
                   as c5, 
                (select student_id from students)
                   as c6, 
                ref_7.student_id2 as c7, 
                ref_7.student_id2 as c8, 
                ref_7.student_id as c9, 
                ref_9.student_id2 as c10, 
                ref_7.student_id2 as c11, 
                ref_7.student_id2 as c12, 
                38 as c13, 
                ref_6.student_id2 as c14, 
                44 as c15, 
                ref_9.student_id as c16, 
                ref_7.student_id2 as c17, 
                (select student_id from students)
                   as c18, 
                ref_8.student_id2 as c19, 
                (select student_id2 from students)
                   as c20
              from 
                students as ref_8
                  right join students as ref_9
                  on ((select student_id from students)
                         >
-- 1262129793
 ref_7.student_id)
              where (ref_8.student_id <>
-- 427107603
 ref_8.student_id) 
                or (58 is NULL))) 
          and (ref_5.student_id2 LIKE
-- 1233530952
 ref_6.student_id2)) as subq_2
  where (1<>1))
select  
    case when ref_11.c2 =
-- 25314788
 ref_10.c3 then ref_13.student_id else ref_13.student_id end
       as c0, 
    (select student_id from students)
       as c1, 
    93 as c2
  from 
    jennifer_1 as ref_10
            inner join jennifer_0 as ref_11
              left join students as ref_12
              on ((ref_12.student_id >
-- 1262129793
 ref_11.c2) 
                  or (ref_11.c1 MOD
-- 203684112
 ref_12.student_id))
            on ((1=1))
          inner join students as ref_13
          on (ref_10.c4 <
-- 1794027639
 ref_10.c14)
        left join students as ref_14
        on (ref_13.student_id LIKE
-- 1243128425
 ref_10.c2)
      right join (select  
              ref_15.student_id as c0
            from 
              students as ref_15
            where (ref_15.student_id >
-- 1262129793
 ref_15.student_id) 
              or ((((1<>1)) 
                  or (ref_15.student_id ==
-- 1299707540
 ref_15.student_id)) 
                and ((ref_15.student_id <>
-- 427107603
 ref_15.student_id) 
                  and (ref_15.student_id >
-- 1262129793
 ref_15.student_id)))) as subq_3
        left join students as ref_16
          right join jennifer_1 as ref_17
          on (ref_17.c13 ==
-- 1299707540
 ref_17.c3)
        on (subq_3.c0 is NULL)
      on (EXISTS (
          select  
              ref_16.student_id2 as c0
            from 
              students as ref_18
            where EXISTS (
              select  
                  ref_14.student_id2 as c0, 
                  subq_3.c0 as c1, 
                  ref_19.student_id as c2
                from 
                  students as ref_19
                where subq_3.c0 LIKE
-- 1075156181
 ref_10.c13)))
  where (select student_id from students)
       >=
-- 869635587
 ref_17.c3
