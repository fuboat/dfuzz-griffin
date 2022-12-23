WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    (select student_id2 from students)
       as c1, 
    49 as c2, 
    ref_2.student_id2 as c3, 
    ref_0.student_id2 as c4, 
    case when (case when cast(null as DOUBLE) =
-- 188043983
 ref_0.student_id then ref_1.student_id else ref_1.student_id end
             !=
-- 693866392
 ref_2.student_id) 
        or (((ref_0.student_id is not NULL) 
            and (cast(null as DOUBLE) >=
-- 879683501
 ref_2.student_id)) 
          or (ref_2.student_id LIKE
-- 890060908
 ref_2.student_id2)) then ref_0.student_id2 else ref_0.student_id2 end
       as c5
  from 
    students as ref_0
      inner join students as ref_1
        inner join students as ref_2
        on ((1<>1))
      on (ref_2.student_id !=
-- 693866392
 ref_2.student_id)
  where ref_1.student_id is NULL), 

jennifer_1 AS (select  
    subq_0.c6 as c0, 
    LOG
-- 1423887803
(
      cast(subq_0.c8 as DOUBLE),
      cast(subq_0.c3 as DOUBLE)) as c1
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id as c6, 
          ref_3.student_id as c7, 
          ref_3.student_id as c8, 
          ref_3.student_id2 as c9, 
          ref_3.student_id2 as c10, 
          ref_3.student_id as c11, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0
                from 
                  students as ref_4
                where (ref_3.student_id LIKE
-- 1375552878
 ref_3.student_id) 
                  or (((ref_3.student_id2 is not NULL) 
                      or (EXISTS (
                        select  
                            ref_5.student_id2 as c0, 
                            ref_3.student_id2 as c1, 
                            ref_3.student_id as c2
                          from 
                            students as ref_5
                          where ref_5.student_id =
-- 188043983
 ref_4.student_id))) 
                    and (ref_3.student_id LIKE
-- 1375552878
 ref_3.student_id))) then ref_3.student_id2 else ref_3.student_id2 end
             as c12
        from 
          students as ref_3
        where ref_3.student_id <>
-- 159897004
 ref_3.student_id) as subq_0
  where ((EXISTS (
        select  
            ref_6.student_id as c0, 
            ref_6.student_id as c1, 
            subq_0.c0 as c2, 
            ref_6.student_id as c3, 
            subq_0.c7 as c4, 
            subq_0.c2 as c5, 
            subq_0.c10 as c6, 
            ref_6.student_id2 as c7, 
            subq_0.c10 as c8, 
            ref_6.student_id as c9
          from 
            students as ref_6
          where (1<>1))) 
      and (LOG10
-- 1567254732
(
          cast(subq_0.c4 as DOUBLE)) is NULL)) 
    or (((EXISTS (
          select  
              subq_0.c9 as c0, 
              ref_7.student_id2 as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id2 as c3, 
              subq_0.c3 as c4, 
              ref_7.student_id2 as c5, 
              ref_7.student_id as c6, 
              ref_7.student_id as c7, 
              subq_0.c12 as c8, 
              ref_7.student_id2 as c9
            from 
              students as ref_7
            where subq_0.c3 is NULL)) 
        or (subq_0.c5 is not NULL)) 
      or (subq_0.c1 >
-- 228698447
 subq_0.c1)))
select  
    subq_1.c0 as c0, 
    subq_2.c4 as c1, 
    subq_2.c3 as c2, 
    subq_2.c3 as c3, 
    subq_2.c3 as c4
  from 
    (select  
            ref_8.c1 as c0, 
            ref_8.c3 as c1, 
            ref_8.c0 as c2, 
            ref_8.c3 as c3
          from 
            jennifer_0 as ref_8
          where cast(null as DOUBLE) <=
-- 2045064825
 cast(null as DOUBLE)) as subq_1
      inner join (select  
            ref_9.c1 as c0, 
            ref_10.student_id as c1, 
            ref_9.c0 as c2, 
            ref_9.c1 as c3, 
            ref_10.student_id as c4
          from 
            jennifer_1 as ref_9
              right join students as ref_10
              on (ref_9.c0 = ref_10.student_id )
          where ref_9.c1 is NULL) as subq_2
      on (subq_1.c3 LIKE
-- 1189256387
 subq_2.c2)
  where cast(null as DOUBLE) =
-- 188043983
 subq_2.c4
