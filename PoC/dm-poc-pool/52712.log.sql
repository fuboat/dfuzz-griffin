WITH 
jennifer_0 AS (select  
    ref_1.student_id as c0, 
    ref_1.student_id as c1
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2
          from 
            students as ref_0
          where ref_0.student_id =
-- 1594342280
 ref_0.student_id) as subq_0
      inner join students as ref_1
      on (subq_0.c2 ==
-- 1841723330
 subq_0.c2)
  where ref_1.student_id2 is NULL), 

jennifer_1 AS (select  
    ref_6.student_id2 as c0, 
    ref_6.student_id as c1, 
    69 as c2, 
    subq_1.c9 as c3
  from 
    (select  
            ref_2.student_id as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3, 
            91 as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id as c8, 
            ref_2.student_id as c9, 
            ref_2.student_id2 as c10
          from 
            students as ref_2
          where (select student_id from students)
               is NULL) as subq_1
      inner join (select  
              ref_3.student_id as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id as c2
            from 
              students as ref_3
            where ((ref_3.student_id is not NULL) 
                or (EXISTS (
                  select  
                      ref_4.student_id as c0, 
                      ref_3.student_id2 as c1, 
                      ref_4.student_id2 as c2, 
                      ref_3.student_id2 as c3, 
                      ref_4.student_id2 as c4, 
                      ref_3.student_id as c5, 
                      ref_4.student_id2 as c6, 
                      ref_4.student_id as c7
                    from 
                      students as ref_4
                    where EXISTS (
                      select  
                          ref_4.student_id2 as c0, 
                          ref_3.student_id2 as c1, 
                          ref_3.student_id as c2, 
                          ref_5.student_id as c3, 
                          17 as c4, 
                          ref_4.student_id as c5, 
                          ref_5.student_id as c6, 
                          ref_5.student_id2 as c7, 
                          ref_4.student_id as c8, 
                          ref_3.student_id2 as c9, 
                          ref_4.student_id as c10, 
                          ref_4.student_id2 as c11, 
                          ref_4.student_id as c12
                        from 
                          students as ref_5
                        where ref_5.student_id2 LIKE
-- 1146070203
 ref_5.student_id2)))) 
              or (ref_3.student_id2 LIKE
-- 1146070203
 ref_3.student_id2)) as subq_2
        inner join students as ref_6
          inner join students as ref_7
          on ((1<>1))
        on (subq_2.c2 LIKE
-- 842546208
 subq_2.c1)
      on ((select student_id2 from students)
             LIKE
-- 1146070203
 subq_1.c10)
  where subq_1.c6 is not NULL), 

jennifer_2 AS (select  
    subq_3.c1 as c0, 
    subq_3.c5 as c1, 
    subq_3.c0 as c2, 
    subq_3.c3 as c3, 
    case when ((subq_3.c6 is not NULL) 
          or (subq_3.c5 MOD
-- 1143551670
 (select student_id from students)
              )) 
        and (subq_3.c3 ==
-- 1841723330
 subq_3.c2) then subq_3.c4 else subq_3.c4 end
       as c4, 
    subq_3.c4 as c5, 
    subq_3.c3 as c6, 
    subq_3.c4 as c7, 
    subq_3.c1 as c8, 
    subq_3.c5 as c9, 
    (select student_id2 from students)
       as c10, 
    subq_3.c5 as c11, 
    subq_3.c5 as c12
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id2 as c1, 
          case when (EXISTS (
                select  
                    ref_9.student_id2 as c0, 
                    ref_8.student_id2 as c1, 
                    ref_8.student_id2 as c2
                  from 
                    students as ref_9
                  where ref_9.student_id2 LIKE
-- 2031286403
 ref_8.student_id)) 
              or (EXISTS (
                select  
                    ref_8.student_id as c0, 
                    60 as c1, 
                    ref_8.student_id2 as c2, 
                    ref_10.student_id2 as c3, 
                    ref_8.student_id as c4, 
                    ref_8.student_id2 as c5
                  from 
                    students as ref_10
                  where (1<>1))) then (select student_id from students)
               else (select student_id from students)
               end
             as c2, 
          ref_8.student_id as c3, 
          ref_8.student_id2 as c4, 
          ref_8.student_id as c5, 
          ref_8.student_id2 as c6
        from 
          students as ref_8
        where ref_8.student_id <>
-- 2123826444
 ref_8.student_id) as subq_3
  where (subq_3.c2 is NULL) 
    or ((subq_3.c1 LIKE
-- 1146070203
 subq_3.c4) 
      or ((subq_3.c5 <
-- 1432074123
 subq_3.c3) 
        or (subq_3.c3 ==
-- 1841723330
 case when subq_3.c2 <=
-- 1437626032
 subq_3.c5 then subq_3.c2 else subq_3.c2 end
            )))), 

jennifer_3 AS (select  
    48 as c0, 
    ref_11.student_id as c1, 
    ref_11.student_id as c2, 
    case when ref_11.student_id2 is NULL then ref_11.student_id else ref_11.student_id end
       as c3, 
    ref_11.student_id2 as c4, 
    case when (ref_11.student_id is not NULL) 
        and (ref_11.student_id !=
-- 660765403
 case when ref_11.student_id <>
-- 2123826444
 ref_11.student_id then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ) then ref_11.student_id else ref_11.student_id end
       as c5, 
    ref_11.student_id2 as c6, 
    (select student_id from students)
       as c7, 
    ref_11.student_id as c8, 
    ref_11.student_id2 as c9, 
    ref_11.student_id2 as c10, 
    ref_11.student_id as c11, 
    ref_11.student_id as c12
  from 
    students as ref_11
  where ref_11.student_id <=
-- 1437626032
 ref_11.student_id)
select  
    subq_4.c0 as c0, 
    subq_4.c1 as c1, 
    subq_4.c1 as c2, 
    subq_4.c0 as c3, 
    subq_4.c2 as c4, 
    subq_4.c0 as c5, 
    subq_4.c2 as c6, 
    subq_4.c2 as c7, 
    (select student_id2 from students)
       as c8, 
    (select student_id from students)
       as c9, 
    subq_4.c0 as c10
  from 
    (select  
          ref_12.c7 as c0, 
          ref_13.c1 as c1, 
          ref_12.c10 as c2
        from 
          jennifer_2 as ref_12
            inner join jennifer_2 as ref_13
            on ((1=1))
        where ref_13.c3 !=
-- 660765403
 ref_12.c1) as subq_4
  where (subq_4.c2 LIKE
-- 2031286403
 subq_4.c1) 
    and (cast(null as DOUBLE) >
-- 1224923618
 case when ((select student_id from students)
               =
-- 1594342280
 subq_4.c1) 
          and (subq_4.c1 ==
-- 1841723330
 subq_4.c1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
        )
