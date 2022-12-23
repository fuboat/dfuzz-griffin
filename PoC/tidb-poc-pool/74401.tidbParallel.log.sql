WITH 
jennifer_0 AS (select  
    case when ref_7.ttt <>
-- 778371206
 ref_12.ttt then ref_5.student_id2 else ref_5.student_id2 end
       as c0, 
    83 as c1, 
    ref_9.student_id3 as c2, 
    sha1
-- 1576443582
(
      ref_1.student_id2) as c3, 
    ref_5.student_id2 as c4, 
    ref_4.xxxxxxxx as c5, 
    subq_0.c3 as c6, 
    subq_0.c1 as c7, 
    case when ref_7.ttt LIKE
-- 237158893
 ref_12.xxxxxxxx then VALUES
-- 1017314028
(
        ref_5.student_id3) else VALUES
-- 1017314028
(
        ref_5.student_id3) end
       as c8, 
    ref_4.student_id4 as c9, 
    ref_10.student_id2 as c10, 
    subq_1.c0 as c11, 
    14 as c12, 
    nullif((select student_id from students)
        ,
      subq_1.c1) as c13, 
    ref_8.student_id2 as c14
  from 
    (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_0
            where null /
-- 1153661748
 null) as subq_0
        inner join students as ref_1
            inner join students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id3 = ref_3.student_id )
                inner join students3 as ref_4
                on (ref_4.xxxxxxxx %
-- 1052751783
 ref_4.ttt)
              inner join students as ref_5
              on (ref_4.xxxxxxxx AND
-- 1152247220
 ref_4.ttt)
            on (ref_4.student_id4 is not NULL)
          left join students as ref_6
            inner join students3 as ref_7
              inner join students as ref_8
                  left join students as ref_9
                  on ((select ttt from students3)
                         OR
-- 1209328566
 (select ttt from students3)
                        )
                inner join students as ref_10
                on ((select ttt from students3)
                       /
-- 979977447
 ref_8.student_id)
              on (ref_10.student_id is NULL)
            on (ref_6.student_id3 is not NULL)
          on ((ref_1.student_id3 =
-- 2014387948
 (select student_id4 from students3)
                  ) 
              or (ref_4.ttt ||
-- 1005171236
 ref_4.ttt))
        on (subq_0.c3 = ref_10.student_id )
      right join (select  
              ref_11.student_id2 as c0, 
              ref_11.student_id as c1
            from 
              students as ref_11
            where (1=1)) as subq_1
        inner join students3 as ref_12
        on (ref_12.ttt is NULL)
      on ((1<>1))
  where (ref_12.ttt ||
-- 391307067
 ref_7.xxxxxxxx) 
    or ((ref_8.student_id2 /
-- 971042974
 ref_12.xxxxxxxx) 
      or (null <>
-- 427240128
 ref_12.xxxxxxxx)))
select  
    subq_2.c0 as c0, 
    46 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_14.student_id2 as c0
        from 
          jennifer_0 as ref_13
            left join students as ref_14
              inner join students as ref_15
              on (ref_14.student_id3 = ref_15.student_id )
            on (ref_13.c14 = ref_15.student_id )
        where ref_13.c3 LIKE
-- 191983739
 ref_13.c8) as subq_2
  where subq_2.c0 !=
-- 1527153958
 case when (subq_2.c0 is not NULL) 
        or (subq_2.c0 is NULL) then (select ttt from students3)
         else (select ttt from students3)
         end
      
