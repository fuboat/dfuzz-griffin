WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_3.student_id2 as c1, 
                  ref_0.student_id2 as c2
                from 
                  students as ref_3
                where (EXISTS (
                    select  
                        ref_1.student_id as c0
                      from 
                        students as ref_4
                      where EXISTS (
                        select  
                            ref_5.student_id as c0, 
                            ref_2.student_id as c1, 
                            ref_4.student_id2 as c2, 
                            42 as c3, 
                            ref_5.student_id2 as c4, 
                            ref_2.student_id as c5, 
                            ref_2.student_id as c6, 
                            (select student_id2 from students)
                               as c7, 
                            1 as c8, 
                            ref_4.student_id as c9, 
                            ref_4.student_id2 as c10, 
                            ref_5.student_id2 as c11, 
                            ref_1.student_id as c12, 
                            ref_5.student_id as c13, 
                            (select student_id from students)
                               as c14, 
                            ref_4.student_id as c15
                          from 
                            students as ref_5
                          where 47 is not NULL))) 
                  and (ref_3.student_id2 LIKE
-- 2044897763
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
              inner join students as ref_1
              on (((1<>1)) 
                  and (ref_0.student_id <=
-- 424238335
 ref_0.student_id))
            inner join students as ref_2
            on ((ref_1.student_id =
-- 1649760492
 ref_2.student_id) 
                or ((1<>1)))
        where (ref_1.student_id MOD
-- 1967513926
 ref_1.student_id) 
          or (ref_0.student_id2 is not NULL)) as subq_0
  where (case when EXISTS (
          select  
              subq_0.c0 as c0
            from 
              students as ref_6
            where ref_6.student_id2 LIKE
-- 2044897763
 ref_6.student_id2) then case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                9 as c2
              from 
                students as ref_7
              where EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    subq_0.c0 as c1, 
                    ref_8.student_id as c2, 
                    ref_8.student_id2 as c3, 
                    subq_0.c0 as c4, 
                    (select student_id from students)
                       as c5
                  from 
                    students as ref_8
                  where (subq_0.c0 >=
-- 1025202362
 subq_0.c0) 
                    and ((ref_8.student_id !=
-- 1804289383
 ref_8.student_id) 
                      or ((((1<>1)) 
                          or (subq_0.c0 is NULL)) 
                        and ((select student_id from students)
                             >=
-- 1025202362
 ref_8.student_id))))) then case when subq_0.c0 >
-- 1189641421
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
             else case when subq_0.c0 >
-- 1189641421
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
             end
           else case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                9 as c2
              from 
                students as ref_7
              where EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    subq_0.c0 as c1, 
                    ref_8.student_id as c2, 
                    ref_8.student_id2 as c3, 
                    subq_0.c0 as c4, 
                    (select student_id from students)
                       as c5
                  from 
                    students as ref_8
                  where (subq_0.c0 >=
-- 1025202362
 subq_0.c0) 
                    and ((ref_8.student_id !=
-- 1804289383
 ref_8.student_id) 
                      or ((((1<>1)) 
                          or (subq_0.c0 is NULL)) 
                        and ((select student_id from students)
                             >=
-- 1025202362
 ref_8.student_id))))) then case when subq_0.c0 >
-- 1189641421
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
             else case when subq_0.c0 >
-- 1189641421
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
             end
           end
         LIKE
-- 1102520059
 subq_0.c0) 
    or (subq_0.c0 MOD
-- 1967513926
 subq_0.c0)), 

jennifer_1 AS (select  
    subq_1.c14 as c0, 
    subq_1.c9 as c1, 
    case when subq_1.c3 LIKE
-- 1350490027
 cast(null as DOUBLE) then subq_1.c5 else subq_1.c5 end
       as c2, 
    CONCAT
-- 1548233367
(
      cast(subq_1.c14 as TEXT),
      cast(subq_1.c8 as DOUBLE)) as c3
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_9.student_id as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id as c3, 
          41 as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id2 as c6, 
          ref_9.student_id as c7, 
          ref_9.student_id as c8, 
          ref_9.student_id as c9, 
          ref_9.student_id2 as c10, 
          ref_9.student_id2 as c11, 
          ref_9.student_id as c12, 
          ref_9.student_id as c13, 
          ref_9.student_id2 as c14
        from 
          students as ref_9
        where ref_9.student_id LIKE
-- 1350490027
 ref_9.student_id) as subq_1
  where cast(coalesce(subq_1.c7,
      case when subq_1.c7 ==
-- 596516649
 subq_1.c9 then subq_1.c12 else subq_1.c12 end
        ) as DOUBLE) =
-- 1649760492
 REPEAT
-- 1797073940
(
      cast(subq_1.c0 as DOUBLE),
      cast(subq_1.c2 as DOUBLE)))
select  
    case when ((ref_15.student_id2 LIKE
-- 2044897763
 ref_10.student_id2) 
          and (EXISTS (
            select  
                ref_14.c1 as c0, 
                ref_14.c0 as c1, 
                ref_15.student_id as c2, 
                33 as c3, 
                54 as c4, 
                ref_18.student_id2 as c5, 
                ref_18.student_id as c6
              from 
                jennifer_0 as ref_19
              where (1=1)))) 
        and (ref_18.student_id2 LIKE
-- 2044897763
 ref_16.student_id2) then ref_10.student_id2 else ref_10.student_id2 end
       as c0, 
    ref_18.student_id as c1, 
    ref_15.student_id as c2, 
    ref_12.c0 as c3, 
    ref_10.student_id as c4, 
    ref_10.student_id2 as c5, 
    ref_13.student_id2 as c6, 
    ref_18.student_id as c7, 
    ref_16.student_id as c8, 
    ref_18.student_id2 as c9, 
    case when ref_14.c0 MOD
-- 1967513926
 ref_13.student_id then ref_10.student_id2 else ref_10.student_id2 end
       as c10, 
    ref_18.student_id2 as c11, 
    ref_13.student_id as c12, 
    ref_18.student_id as c13, 
    ref_14.c1 as c14, 
    ref_10.student_id as c15, 
    ref_12.c1 as c16, 
    cast(nullif(ref_14.c1,
      ref_11.c1) as DOUBLE) as c17, 
    (select student_id from students)
       as c18, 
    ref_16.student_id2 as c19, 
    33 as c20, 
    ref_12.c1 as c21, 
    ref_10.student_id as c22, 
    ref_18.student_id2 as c23
  from 
    students as ref_10
        left join jennifer_0 as ref_11
              right join jennifer_0 as ref_12
              on (cast(null as TEXT) LIKE
-- 2044897763
 (select student_id2 from students)
                    )
            right join students as ref_13
              inner join jennifer_0 as ref_14
                inner join students as ref_15
                on ((ref_14.c1 >
-- 1189641421
 ref_15.student_id) 
                    or (ref_14.c1 LIKE
-- 783368690
 ref_15.student_id2))
              on (ref_13.student_id = ref_15.student_id )
            on (ref_13.student_id <>
-- 719885386
 ref_11.c1)
          left join students as ref_16
          on (EXISTS (
              select  
                  ref_14.c0 as c0, 
                  ref_11.c1 as c1, 
                  ref_13.student_id2 as c2
                from 
                  students as ref_17
                where ref_14.c0 is not NULL))
        on (ref_10.student_id = ref_16.student_id )
      inner join students as ref_18
      on (ref_12.c0 ==
-- 596516649
 ref_12.c1)
  where (ref_11.c0 LIKE
-- 1350490027
 ref_16.student_id) 
    or (((ref_16.student_id LIKE
-- 783368690
 ref_18.student_id2) 
        and (ref_18.student_id2 is not NULL)) 
      and (((select student_id from students)
             <
-- 1957747793
 ref_12.c0) 
        and (ref_14.c1 <
-- 1957747793
 ref_13.student_id)))
