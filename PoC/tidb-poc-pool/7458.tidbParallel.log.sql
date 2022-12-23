WITH 
jennifer_0 AS (select  
    case when EXISTS (
        select  
            ref_0.student_id as c0, 
            ref_1.student_id4 as c1, 
            ref_1.xxxxxxxx as c2, 
            48 as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6
          from 
            students3 as ref_1
          where ((ref_1.xxxxxxxx >
-- 1520223205
 null) 
              or ((1<>1))) 
            and ((ref_0.student_id3 XOR
-- 1983228458
 ref_1.xxxxxxxx) 
              and ((1=1)))) then ref_0.student_id2 else ref_0.student_id2 end
       as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id3 as c6, 
    (select ttt from students3)
       as c7, 
    ref_0.student_id as c8
  from 
    students as ref_0
  where coalesce(null,
      (select ttt from students3)
        ) ||
-- 1319041805
 STRCMP
-- 1131491977
(
      coalesce((select xxxxxxxx from students3)
          ,
        null),
      nullif(nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ),
        coalesce(null,
          (select xxxxxxxx from students3)
            ))))
select  
    ref_8.xxxxxxxx as c0, 
    ref_10.student_id as c1
  from 
    students3 as ref_2
            left join students as ref_3
            on ((select student_id3 from students)
                   is not NULL)
          left join students as ref_4
            right join students3 as ref_5
            on (ref_4.student_id3 %
-- 149798315
 ref_5.ttt)
          on (ref_3.student_id !=
-- 35005211
 ref_2.xxxxxxxx)
        right join (select  
                ref_6.xxxxxxxx as c0, 
                ref_6.student_id4 as c1, 
                ref_6.ttt as c2
              from 
                students3 as ref_6
              where ref_6.student_id4 <
-- 1544617505
 ref_6.student_id4) as subq_0
          right join students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.xxxxxxxx = ref_8.xxxxxxxx )
            inner join jennifer_0 as ref_9
                  inner join students as ref_10
                  on (ref_10.student_id2 is not NULL)
                inner join students as ref_11
                on (ref_9.c7 ||
-- 1319041805
 null)
              inner join students as ref_12
              on (null XOR
-- 1826620483
 ref_9.c7)
            on (ref_11.student_id3 is NULL)
          on (((ref_11.student_id3 =
-- 1797073940
 ref_8.student_id4) 
                or (subq_0.c2 ^
-- 2077211388
 ref_8.ttt)) 
              and (null XOR
-- 1251300606
 subq_0.c0))
        on (ref_3.student_id = ref_11.student_id )
      inner join students3 as ref_13
      on (ref_5.xxxxxxxx >
-- 1520223205
 ref_5.xxxxxxxx)
  where ((((select ttt from students3)
             *
-- 1373226340
 ref_2.xxxxxxxx) 
        and (ref_7.xxxxxxxx |
-- 1344593499
 VALUES
-- 893920964
(
            subq_0.c0))) 
      and (ref_7.ttt |
-- 738393740
 subq_0.c2)) 
    or (ref_4.student_id %
-- 149798315
 (select ttt from students3)
        )
