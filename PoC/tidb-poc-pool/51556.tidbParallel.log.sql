WITH 
jennifer_0 AS (select  
    subq_0.c10 as c0, 
    subq_0.c3 as c1
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id2 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id3 as c5, 
          case when (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_1.ttt as c1, 
                    ref_0.student_id2 as c2, 
                    ref_1.student_id4 as c3, 
                    ref_1.ttt as c4, 
                    ref_0.student_id3 as c5, 
                    ref_1.ttt as c6, 
                    ref_1.student_id4 as c7, 
                    ref_1.student_id4 as c8, 
                    ref_1.ttt as c9, 
                    ref_0.student_id as c10, 
                    (select xxxxxxxx from students3)
                       as c11
                  from 
                    students3 as ref_1
                  where (1<>1))) 
              or ((null OR
-- 850375125
 ref_0.student_id2) 
                and ((select ttt from students3)
                     *
-- 297265269
 (select ttt from students3)
                    )) then ref_0.student_id2 else ref_0.student_id2 end
             as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where ref_0.student_id2 is not NULL) as subq_0
  where ((subq_0.c6 is not NULL) 
      and ((subq_0.c2 /
-- 1000080523
 (select ttt from students3)
            ) 
        or ((select ttt from students3)
             &&
-- 827081697
 null))) 
    and (subq_0.c2 <
-- 151264814
 subq_0.c1))
select  
    subq_1.c2 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    subq_1.c1 as c3, 
    subq_1.c3 as c4, 
    subq_1.c2 as c5, 
    subq_1.c4 as c6, 
    CHAR
-- 771528058
(
      coalesce(null,
        null),
      (select student_id4 from students3)
        ) as c7, 
    subq_1.c4 as c8
  from 
    (select  
          ref_5.student_id3 as c0, 
          ref_3.student_id2 as c1, 
          ref_2.c1 as c2, 
          ref_3.student_id as c3, 
          ref_5.student_id2 as c4
        from 
          jennifer_0 as ref_2
              left join students as ref_3
              on (ref_2.c0 = ref_3.student_id )
            inner join students as ref_4
              inner join students as ref_5
              on ((select ttt from students3)
                     XOR
-- 1413198849
 (select ttt from students3)
                    )
            on ((ref_5.student_id ^
-- 1396861354
 (select ttt from students3)
                    ) 
                or ((1=1)))
        where (select xxxxxxxx from students3)
             /
-- 2140634059
 ref_3.student_id3) as subq_1
  where EXISTS (
    select  
        SHA1
-- 1358072012
(
          subq_1.c2) as c0, 
        ref_6.c0 as c1, 
        41 as c2, 
        ref_6.c0 as c3, 
        ref_6.c1 as c4, 
        ref_6.c1 as c5, 
        ref_6.c1 as c6, 
        subq_1.c0 as c7, 
        case when subq_1.c2 is not NULL then subq_1.c0 else subq_1.c0 end
           as c8, 
        subq_1.c4 as c9, 
        38 as c10
      from 
        jennifer_0 as ref_6
      where subq_1.c4 =
-- 1336772066
 nullif(null,
          case when subq_1.c2 ^
-- 323537084
 subq_1.c2 then null else null end
            ))
