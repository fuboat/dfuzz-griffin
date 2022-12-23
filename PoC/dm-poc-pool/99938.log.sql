WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    case when (ref_0.student_id !=
-- 467570849
 ref_0.student_id) 
        and (EXISTS (
          select  
              ref_0.student_id2 as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id2 as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_1
                inner join students as ref_2
                on (ref_2.student_id MOD
-- 940991437
 ref_1.student_id)
            where ((ref_0.student_id LIKE
-- 2080307924
 ref_1.student_id) 
                and ((1=1))) 
              or ((1<>1)))) then ref_0.student_id2 else ref_0.student_id2 end
       as c1, 
    (select student_id from students)
       as c2, 
    ref_0.student_id as c3, 
    ref_0.student_id as c4
  from 
    students as ref_0
  where (EXISTS (
      select  
          ref_4.student_id2 as c0
        from 
          students as ref_3
              left join students as ref_4
              on ((1=1))
            inner join students as ref_5
            on (ref_3.student_id = ref_5.student_id )
        where ((1=1)) 
          or ((((1<>1)) 
              and (ref_0.student_id !=
-- 467570849
 ref_0.student_id)) 
            or ((ref_5.student_id >
-- 812268870
 (select student_id from students)
                  ) 
              and ((cast(null as DOUBLE) ==
-- 478479218
 (select student_id from students)
                    ) 
                or ((ref_3.student_id2 LIKE
-- 763917091
 ref_4.student_id) 
                  or ((select student_id from students)
                       LIKE
-- 1335324148
 ref_4.student_id2))))))) 
    and ((ref_0.student_id LIKE
-- 2080307924
 ref_0.student_id) 
      or (cast(null as DOUBLE) <=
-- 440699015
 NOW
-- 527580747
(
          cast(cast(null as DOUBLE) as DOUBLE))))), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2
  from 
    (select  
          53 as c0, 
          ref_6.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_6.student_id as c0, 
                  ref_6.student_id as c1, 
                  ref_7.student_id as c2, 
                  ref_6.student_id2 as c3, 
                  ref_7.student_id2 as c4, 
                  ref_6.student_id2 as c5, 
                  ref_6.student_id as c6, 
                  ref_7.student_id as c7, 
                  ref_6.student_id as c8, 
                  ref_6.student_id as c9, 
                  ref_7.student_id as c10, 
                  ref_7.student_id2 as c11, 
                  ref_7.student_id2 as c12, 
                  ref_6.student_id2 as c13, 
                  ref_6.student_id2 as c14
                from 
                  students as ref_7
                where ref_6.student_id2 LIKE
-- 1170563639
 ref_7.student_id2) then ref_6.student_id else ref_6.student_id end
             as c2
        from 
          students as ref_6
        where (ref_6.student_id >=
-- 1920060222
 ref_6.student_id) 
          and (((1=1)) 
            or ((select student_id from students)
                 >=
-- 1920060222
 ref_6.student_id))) as subq_0
  where case when EXISTS (
        select  
            ref_8.student_id2 as c0, 
            subq_0.c1 as c1, 
            ref_8.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id2 as c5, 
            (select student_id from students)
               as c6
          from 
            students as ref_8
          where ref_8.student_id is NULL) then case when subq_0.c2 >=
-- 1920060222
 subq_0.c2 then (select student_id from students)
           else (select student_id from students)
           end
         else case when subq_0.c2 >=
-- 1920060222
 subq_0.c2 then (select student_id from students)
           else (select student_id from students)
           end
         end
       LIKE
-- 1335324148
 cast(coalesce(case when (1=1) then subq_0.c1 else subq_0.c1 end
        ,
      subq_0.c1) as TEXT)), 

jennifer_2 AS (select  
    case when subq_1.c0 LIKE
-- 1170563639
 subq_1.c0 then 19 else 19 end
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4
  from 
    (select  
          ref_11.student_id2 as c0
        from 
          students as ref_9
              right join students as ref_10
              on (((ref_9.student_id MOD
-- 940991437
 ref_10.student_id) 
                    or ((ref_9.student_id is not NULL) 
                      or (ref_10.student_id2 LIKE
-- 1170563639
 ref_10.student_id2))) 
                  or (ref_9.student_id2 LIKE
-- 763917091
 ref_9.student_id))
            inner join students as ref_11
            on ((1<>1))
        where (select student_id from students)
             MOD
-- 940991437
 ref_9.student_id) as subq_1
  where ((1=1)) 
    and ((1=1)))
select  
    subq_2.c3 as c0, 
    case when (subq_2.c1 >
-- 812268870
 ref_13.student_id) 
        or (subq_2.c1 ==
-- 478479218
 ref_13.student_id) then ref_12.c1 else ref_12.c1 end
       as c1, 
    case when (ref_13.student_id <=
-- 440699015
 ref_13.student_id) 
        and ((subq_2.c0 is NULL) 
          or (ref_13.student_id >=
-- 1920060222
 subq_2.c1)) then subq_2.c1 else subq_2.c1 end
       as c2, 
    ref_13.student_id as c3, 
    subq_2.c4 as c4, 
    ref_12.c2 as c5, 
    ref_12.c3 as c6, 
    ref_12.c2 as c7, 
    ref_13.student_id2 as c8, 
    subq_2.c1 as c9, 
    ExtractValue
-- 1928997396
(
      cast(subq_2.c1 as DOUBLE),
      cast(ref_12.c3 as TEXT)) as c10, 
    LOCATE
-- 1579970931
(
      cast(ref_12.c3 as TEXT),
      cast(ref_12.c4 as TEXT)) as c11, 
    ref_13.student_id as c12, 
    ref_12.c4 as c13, 
    64 as c14, 
    ref_12.c3 as c15
  from 
    jennifer_2 as ref_12
        inner join students as ref_13
        on ((((ref_13.student_id <=
-- 440699015
 ref_13.student_id) 
                or (ref_13.student_id =
-- 1224493589
 ref_13.student_id)) 
              or ((ref_12.c2 LIKE
-- 763917091
 ref_13.student_id) 
                and (((1<>1)) 
                  or (((select student_id from students)
                         MOD
-- 940991437
 (select student_id from students)
                        ) 
                    or (ref_12.c2 is not NULL))))) 
            and (ref_13.student_id <=
-- 440699015
 ref_13.student_id))
      left join (select  
            (select student_id2 from students)
               as c0, 
            ref_14.student_id as c1, 
            ref_14.student_id2 as c2, 
            ref_14.student_id2 as c3, 
            ref_14.student_id2 as c4
          from 
            students as ref_14
          where (ref_14.student_id LIKE
-- 2080307924
 ref_14.student_id) 
            and ((1<>1))) as subq_2
      on (EXISTS (
          select  
              ref_12.c0 as c0, 
              ref_13.student_id as c1
            from 
              jennifer_2 as ref_15
            where subq_2.c0 is not NULL))
  where EXISTS (
    select  
        81 as c0, 
        ref_13.student_id as c1, 
        ref_16.c0 as c2
      from 
        jennifer_1 as ref_16
      where ((subq_2.c1 LIKE
-- 2080307924
 ref_13.student_id) 
          or (subq_2.c1 ==
-- 478479218
 subq_2.c1)) 
        or (ref_13.student_id MOD
-- 940991437
 ref_13.student_id))
