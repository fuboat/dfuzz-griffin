WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    (select student_id from students)
       as c1, 
    subq_0.c4 as c2, 
    subq_0.c5 as c3, 
    least
-- 104023856
(
      subq_0.c1,
      subq_0.c4) as c4, 
    subq_0.c0 as c5, 
    subq_0.c2 as c6
  from 
    students3 as ref_0
      left join (select  
            ref_1.student_id4 as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.ttt as c2, 
            ref_1.student_id4 as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_1.xxxxxxxx as c5
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx OR
-- 126107205
 ref_1.xxxxxxxx) as subq_0
      on (ref_0.student_id4 = subq_0.c0 )
  where ((EXISTS (
        select  
            ref_0.ttt as c0, 
            ref_2.xxxxxxxx as c1, 
            20 as c2
          from 
            students3 as ref_2
          where subq_0.c0 /
-- 1789366143
 ref_2.student_id4)) 
      or (((select student_id4 from students3)
             <>
-- 638422090
 subq_0.c2) 
        or (EXISTS (
          select  
              ref_3.ttt as c0, 
              83 as c1, 
              ref_0.xxxxxxxx as c2
            from 
              students3 as ref_3
            where (EXISTS (
                select  
                    ref_0.xxxxxxxx as c0, 
                    subq_0.c0 as c1, 
                    34 as c2, 
                    ref_0.ttt as c3
                  from 
                    students3 as ref_4
                  where ((1=1)) 
                    and (null &&
-- 269455306
 (select student_id from students)
                        ))) 
              and (EXISTS (
                select  
                    98 as c0, 
                    subq_0.c0 as c1, 
                    ref_5.student_id4 as c2, 
                    ref_3.student_id4 as c3, 
                    ref_3.xxxxxxxx as c4, 
                    subq_0.c5 as c5, 
                    ref_5.student_id4 as c6, 
                    subq_0.c2 as c7, 
                    ref_0.xxxxxxxx as c8
                  from 
                    students3 as ref_5
                  where ref_0.student_id4 %
-- 412776091
 ref_0.student_id4)))))) 
    and (subq_0.c3 >=
-- 1781999754
 subq_0.c5)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    96 as c1, 
    subq_1.c1 as c2, 
    case when (select ttt from students3)
           &&
-- 1194953865
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
       as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5, 
    subq_1.c1 as c6, 
    subq_1.c1 as c7
  from 
    (select  
          ref_8.student_id3 as c0, 
          ref_6.xxxxxxxx as c1
        from 
          students3 as ref_6
            right join students as ref_7
                right join students as ref_8
                on (((select ttt from students3)
                         AND
-- 235649157
 (select xxxxxxxx from students3)
                        ) 
                    and ((select ttt from students3)
                         &
-- 939819582
 null))
              left join students3 as ref_9
              on (ref_7.student_id2 <
-- 1012502954
 ref_9.ttt)
            on (ref_9.xxxxxxxx ^
-- 1372261796
 60)
        where ((ref_8.student_id2 is NULL) 
            and (ref_8.student_id2 XOR
-- 394633074
 ref_6.xxxxxxxx)) 
          and ((((1<>1)) 
              and ((1<>1))) 
            or (ref_8.student_id AND
-- 1192707556
 ref_9.xxxxxxxx))) as subq_1
  where LENGTH
-- 1335757408
(
      VALUES
-- 335635625
(
        subq_1.c1)) <
-- 740759355
 subq_1.c1)
select  
    case when EXISTS (
        select  
            subq_2.c0 as c0, 
            subq_2.c0 as c1, 
            ref_13.c2 as c2, 
            subq_2.c0 as c3, 
            ref_14.c5 as c4
          from 
            jennifer_1 as ref_13
              inner join jennifer_0 as ref_14
              on (ref_14.c5 &&
-- 1610120709
 ref_13.c2)
          where (((ref_14.c6 =
-- 1797073940
 ref_14.c0) 
                or (subq_2.c0 ^
-- 126401947
 ref_14.c6)) 
              and (ref_14.c6 >=
-- 950390868
 ref_13.c3)) 
            and ((select ttt from students3)
                 <>
-- 1850952926
 ref_14.c0)) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c0, 
    (select ttt from students3)
       as c1, 
    subq_2.c0 as c2, 
    nullif(subq_2.c0,
      subq_2.c0) as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    (select student_id from students)
       as c7, 
    subq_2.c0 as c8, 
    subq_2.c0 as c9, 
    (select student_id from students)
       as c10, 
    subq_2.c0 as c11, 
    subq_2.c0 as c12
  from 
    (select  
          47 as c0
        from 
          students as ref_10
            right join jennifer_0 as ref_11
            on ((ref_11.c6 OR
-- 885799631
 ref_11.c6) 
                or (ref_10.student_id3 is NULL))
        where EXISTS (
          select  
              ref_11.c1 as c0, 
              ref_10.student_id2 as c1
            from 
              students as ref_12
            where ref_11.c6 is not NULL)) as subq_2
  where case when case when (1=1) then case when ((subq_2.c0 ||
-- 1500474762
 subq_2.c0) 
                and (subq_2.c0 AND
-- 496060028
 subq_2.c0)) 
              or (((select ttt from students3)
                     /
-- 653468858
 (select xxxxxxxx from students3)
                    ) 
                and (subq_2.c0 is NULL)) then null else null end
             else case when ((subq_2.c0 ||
-- 1500474762
 subq_2.c0) 
                and (subq_2.c0 AND
-- 496060028
 subq_2.c0)) 
              or (((select ttt from students3)
                     /
-- 653468858
 (select xxxxxxxx from students3)
                    ) 
                and (subq_2.c0 is NULL)) then null else null end
             end
           AND
-- 1498617647
 (select xxxxxxxx from students3)
           then subq_2.c0 else subq_2.c0 end
       ||
-- 1500474762
 subq_2.c0
