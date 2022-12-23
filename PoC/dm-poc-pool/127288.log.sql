WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_0.student_id2 as c4
                from 
                  students as ref_1
                where EXISTS (
                  select  
                      ref_1.student_id2 as c0, 
                      ref_0.student_id2 as c1
                    from 
                      students as ref_2
                    where ((ref_2.student_id =
-- 1649760492
 (select student_id from students)
                            ) 
                        and (ref_2.student_id is not NULL)) 
                      and ((ref_1.student_id LIKE
-- 783368690
 ref_2.student_id2) 
                        and ((1=1))))) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id2 as c0, 
              ref_4.student_id as c1
            from 
              students as ref_3
                left join students as ref_4
                on ((ref_4.student_id LIKE
-- 1350490027
 (select student_id from students)
                        ) 
                    and (ref_3.student_id2 is not NULL))
            where EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id as c2, 
                  ref_4.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  (select student_id from students)
                     as c5, 
                  ref_4.student_id2 as c6, 
                  ref_5.student_id2 as c7, 
                  ref_4.student_id as c8, 
                  ref_5.student_id as c9, 
                  ref_4.student_id as c10, 
                  ref_5.student_id as c11, 
                  ref_0.student_id2 as c12
                from 
                  students as ref_5
                where ref_3.student_id2 is not NULL))) as subq_0
  where (((subq_0.c0 is not NULL) 
        and (subq_0.c0 is not NULL)) 
      or (((subq_0.c1 >=
-- 1025202362
 subq_0.c1) 
          or (subq_0.c1 <=
-- 424238335
 subq_0.c1)) 
        or (((subq_0.c1 =
-- 1649760492
 subq_0.c1) 
            or ((select student_id from students)
                 <
-- 1957747793
 subq_0.c1)) 
          or (EXISTS (
            select  
                subq_0.c1 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                ref_6.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                subq_0.c0 as c5, 
                subq_0.c0 as c6, 
                ref_6.student_id2 as c7, 
                subq_0.c1 as c8
              from 
                students as ref_6
              where subq_0.c1 >=
-- 1025202362
 subq_0.c1))))) 
    or (case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
         <
-- 1957747793
 subq_0.c1)), 

jennifer_1 AS (select  
    subq_1.c7 as c0, 
    subq_1.c0 as c1, 
    subq_1.c9 as c2, 
    subq_1.c0 as c3, 
    subq_1.c6 as c4, 
    case when subq_1.c8 <=
-- 424238335
 subq_1.c0 then subq_1.c2 else subq_1.c2 end
       as c5
  from 
    (select  
          ref_7.student_id as c0, 
          ref_8.student_id as c1, 
          ref_8.student_id2 as c2, 
          ref_7.student_id as c3, 
          ref_8.student_id as c4, 
          46 as c5, 
          ref_8.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_7.student_id as c8, 
          (select student_id2 from students)
             as c9
        from 
          students as ref_7
            left join students as ref_8
            on (ref_8.student_id is NULL)
        where cast(null as DOUBLE) >
-- 1189641421
 ref_8.student_id) as subq_1
  where case when cast(nullif(subq_1.c3,
          subq_1.c8) as DOUBLE) ==
-- 596516649
 subq_1.c4 then subq_1.c3 else subq_1.c3 end
       ==
-- 596516649
 (select student_id from students)
      )
select  
    ref_13.c0 as c0, 
    REGEXP_LIKE
-- 1069755936
(
      cast(ref_9.c4 as TEXT),
      cast(subq_2.c2 as DOUBLE)) as c1
  from 
    jennifer_1 as ref_9
      inner join (select  
              ref_10.student_id2 as c0, 
              28 as c1, 
              ref_10.student_id as c2, 
              ref_10.student_id2 as c3
            from 
              students as ref_10
            where ref_10.student_id <
-- 1957747793
 ref_10.student_id) as subq_2
        left join (select  
                ref_11.c0 as c0, 
                ref_11.c2 as c1, 
                ref_11.c2 as c2, 
                ref_11.c6 as c3, 
                ref_11.c5 as c4
              from 
                jennifer_0 as ref_11
              where EXISTS (
                select  
                    33 as c0, 
                    ref_12.student_id2 as c1, 
                    ref_12.student_id as c2
                  from 
                    students as ref_12
                  where ref_11.c6 is not NULL)) as subq_3
          left join jennifer_0 as ref_13
          on (subq_3.c3 = ref_13.c1 )
        on (ref_13.c2 MOD
-- 1967513926
 ref_13.c2)
      on (cast(null as DOUBLE) MOD
-- 1967513926
 ref_9.c3)
  where ref_13.c1 MOD
-- 1967513926
 ref_13.c2
