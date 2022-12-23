WITH 
jennifer_0 AS (select  
    coalesce(subq_0.c5,
      subq_0.c4) as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2
  from 
    (select  
          ref_1.student_id3 as c0, 
          ref_3.student_id3 as c1, 
          case when ref_5.ttt !=
-- 1293682355
 ref_5.xxxxxxxx then ref_5.ttt else ref_5.ttt end
             as c2, 
          ref_0.student_id3 as c3, 
          ref_4.xxxxxxxx as c4, 
          ref_5.xxxxxxxx as c5, 
          (select student_id2 from students)
             as c6, 
          ref_2.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_3.student_id as c9, 
          VALUES
-- 258961314
(
            ref_4.xxxxxxxx) as c10
        from 
          students as ref_0
                  right join students as ref_1
                  on (ref_1.student_id3 =
-- 818709112
 ref_1.student_id3)
                inner join students as ref_2
                on (ref_2.student_id is not NULL)
              right join students as ref_3
              on (((((1=1)) 
                      and (ref_3.student_id3 is NULL)) 
                    and (null OR
-- 1459060366
 ref_0.student_id)) 
                  and ((1=1)))
            right join students3 as ref_4
              inner join students3 as ref_5
              on (ref_5.ttt XOR
-- 470402871
 ref_4.ttt)
            on (null =
-- 1168845736
 ref_4.xxxxxxxx)
        where ref_4.ttt /
-- 1254031371
 ref_4.xxxxxxxx) as subq_0
  where (subq_0.c10 AND
-- 1334963259
 subq_0.c2) 
    or (subq_0.c4 XOR
-- 792693078
 subq_0.c5)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    case when (subq_1.c2 ^
-- 1171061130
 null) 
        and ((select student_id from students)
             XOR
-- 1889367053
 subq_1.c2) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c1, 
    coalesce(10,
      subq_1.c0) as c2, 
    subq_1.c1 as c3, 
    subq_1.c1 as c4, 
    case when (select ttt from students3)
           OR
-- 1627330987
 case when (select ttt from students3)
               AND
-- 379215053
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then subq_1.c1 else subq_1.c1 end
       as c5, 
    greatest
-- 899987211
(
      coalesce(null,
        (select ttt from students3)
          ),
      subq_1.c1) as c6, 
    subq_1.c0 as c7
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_6.student_id3 as c1, 
          (select student_id2 from students)
             as c2
        from 
          students as ref_6
            inner join students as ref_7
            on (ref_7.student_id2 ||
-- 1175911635
 null)
        where ref_7.student_id2 is not NULL) as subq_1
  where case when subq_1.c2 is not NULL then subq_1.c0 else subq_1.c0 end
       =
-- 818709112
 subq_1.c0)
select  
    ref_8.student_id2 as c0, 
    ref_8.student_id3 as c1, 
    ref_8.student_id2 as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id2 as c4, 
    ref_8.student_id3 as c5, 
    ref_8.student_id2 as c6, 
    ref_8.student_id2 as c7, 
    ref_8.student_id2 as c8
  from 
    students as ref_8
  where (EXISTS (
      select  
          ref_10.student_id2 as c0
        from 
          jennifer_0 as ref_9
            inner join students as ref_10
            on (((ref_8.student_id2 /
-- 1921277820
 null) 
                  and (ref_10.student_id2 ^
-- 758089360
 ref_9.c0)) 
                or ((1<>1)))
        where null ||
-- 5363869
 ref_8.student_id3)) 
    and ((ref_8.student_id2 is not NULL) 
      and (((select ttt from students3)
             is NULL) 
        and (EXISTS (
          select  
              ref_8.student_id as c0, 
              ref_11.student_id as c1, 
              ref_8.student_id2 as c2, 
              ref_8.student_id3 as c3, 
              ref_11.student_id2 as c4, 
              ref_8.student_id2 as c5, 
              ref_11.student_id3 as c6, 
              ref_8.student_id2 as c7, 
              ref_8.student_id as c8, 
              ref_8.student_id as c9, 
              (select student_id2 from students)
                 as c10, 
              ref_8.student_id2 as c11, 
              ref_11.student_id as c12, 
              ref_11.student_id3 as c13, 
              ref_11.student_id as c14, 
              ref_11.student_id as c15, 
              ref_11.student_id2 as c16, 
              ref_11.student_id3 as c17
            from 
              students as ref_11
            where (ref_8.student_id >=
-- 274957172
 null) 
              or (ref_11.student_id3 OR
-- 662544728
 ref_11.student_id3)))))
