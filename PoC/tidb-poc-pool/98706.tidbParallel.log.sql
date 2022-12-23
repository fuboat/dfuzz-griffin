select  
  ref_0.student_id as c0, 
  (select student_id2 from students)
     as c1
from 
  students as ref_0
        inner join students as ref_1
        on ((((1=1)) 
              or (EXISTS (
                select  
                    ref_2.student_id3 as c0
                  from 
                    students as ref_2
                  where (null <>
-- 2113903881
 (select ttt from students3)
                        ) 
                    and ((select xxxxxxxx from students3)
                         LIKE
-- 1503885238
 ref_2.student_id3)))) 
            and ((ref_1.student_id ||
-- 76593093
 (select xxxxxxxx from students3)
                  ) 
              or (((1<>1)) 
                or ((1<>1)))))
      inner join (select  
            ref_3.student_id as c0, 
            ref_5.ttt as c1, 
            ref_3.student_id as c2, 
            ref_5.student_id4 as c3, 
            ref_4.student_id3 as c4, 
            (select student_id from students)
               as c5, 
            ref_4.student_id3 as c6, 
            ref_5.xxxxxxxx as c7, 
            (select student_id3 from students)
               as c8, 
            ref_4.student_id as c9, 
            ref_3.student_id2 as c10
          from 
            students as ref_3
                inner join students as ref_4
                on (ref_3.student_id2 = ref_4.student_id )
              inner join students3 as ref_5
              on (ref_4.student_id2 is not NULL)
          where (select student_id4 from students3)
               =
-- 1065311705
 ref_5.xxxxxxxx) as subq_0
      on (ref_0.student_id3 is NULL)
    right join students as ref_6
        left join (select  
              ref_7.xxxxxxxx as c0, 
              ref_8.student_id as c1, 
              ref_7.ttt as c2, 
              ref_8.student_id2 as c3, 
              ref_7.ttt as c4, 
              ref_8.student_id as c5, 
              ref_7.xxxxxxxx as c6, 
              ref_8.student_id as c7, 
              ref_7.ttt as c8, 
              (select student_id4 from students3)
                 as c9, 
              ref_8.student_id as c10, 
              ref_8.student_id2 as c11, 
              ref_8.student_id2 as c12, 
              ref_7.xxxxxxxx as c13, 
              ref_8.student_id3 as c14, 
              ref_8.student_id3 as c15, 
              ref_8.student_id2 as c16, 
              ref_8.student_id3 as c17, 
              ref_7.student_id4 as c18
            from 
              students3 as ref_7
                left join students as ref_8
                on (ref_7.xxxxxxxx <=
-- 1273911899
 ref_8.student_id2)
            where ((1=1)) 
              or ((ref_8.student_id2 XOR
-- 1826620483
 ref_7.xxxxxxxx) 
                and (ref_7.xxxxxxxx AND
-- 828388027
 (select student_id4 from students3)
                    ))) as subq_1
        on (ref_6.student_id3 = subq_1.c1 )
      left join students3 as ref_9
      on (subq_1.c0 = ref_9.xxxxxxxx )
    on (ref_0.student_id MOD
-- 1941690360
 subq_1.c2)
where (((select student_id4 from students3)
         >=
-- 1676902021
 subq_0.c1) 
    or ((ref_9.ttt is not NULL) 
      or (subq_0.c7 <
-- 1285228804
 subq_1.c17))) 
  or (ref_6.student_id3 ^
-- 773319847
 VALUES
-- 146266066
(
      subq_1.c13))