WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c6 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c3 as c3, 
    subq_0.c5 as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_1.student_id2 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          ref_1.student_id2 as c3, 
          46 as c4, 
          ref_4.student_id3 as c5, 
          ref_3.xxxxxxxx as c6
        from 
          students3 as ref_0
                inner join students as ref_1
                on (((1=1)) 
                    or (EXISTS (
                      select  
                          ref_1.student_id as c0, 
                          ref_0.xxxxxxxx as c1, 
                          ref_1.student_id3 as c2, 
                          (select xxxxxxxx from students3)
                             as c3, 
                          ref_1.student_id as c4
                        from 
                          students as ref_2
                        where ((ref_2.student_id2 !=
-- 1244453596
 ref_1.student_id3) 
                            and ((1<>1))) 
                          or (ref_2.student_id LIKE
-- 1460654187
 ref_1.student_id))))
              inner join students3 as ref_3
              on (ref_1.student_id2 >=
-- 1731563037
 ref_1.student_id2)
            left join students as ref_4
              left join students as ref_5
              on (ref_4.student_id = ref_5.student_id )
            on ((ref_4.student_id LIKE
-- 495375861
 ref_3.xxxxxxxx) 
                or ((1=1)))
        where ref_4.student_id <=
-- 1336194465
 ref_4.student_id3) as subq_0
  where EXISTS (
    select  
        subq_0.c4 as c0, 
        subq_0.c4 as c1
      from 
        students as ref_6
      where subq_0.c1 LIKE
-- 495375861
 case when subq_0.c3 !=
-- 1244453596
 subq_0.c1 then subq_0.c6 else subq_0.c6 end
          )), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    ref_8.xxxxxxxx as c1, 
    subq_1.c1 as c2, 
    60 as c3, 
    ref_8.xxxxxxxx as c4, 
    subq_1.c1 as c5, 
    subq_1.c1 as c6, 
    subq_1.c1 as c7
  from 
    (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id3 as c1
          from 
            students as ref_7
          where ((ref_7.student_id2 ==
-- 421825361
 ref_7.student_id2) 
              or (ref_7.student_id <>
-- 831099451
 ref_7.student_id2)) 
            or ((1=1))) as subq_1
      right join students3 as ref_8
      on (subq_1.c1 !=
-- 1244453596
 subq_1.c0)
  where subq_1.c0 MOD
-- 575705360
 cast(coalesce(subq_1.c1,
      subq_1.c1) as INT)), 

jennifer_2 AS (select  
    ref_10.xxxxxxxx as c0
  from 
    students as ref_9
          inner join students3 as ref_10
          on ((1<>1))
        left join (select  
              ref_11.student_id3 as c0, 
              ref_11.student_id2 as c1, 
              92 as c2, 
              (select xxxxxxxx from students3)
                 as c3, 
              ref_11.student_id3 as c4, 
              ref_11.student_id as c5, 
              ref_11.student_id2 as c6, 
              ref_11.student_id2 as c7, 
              ref_11.student_id3 as c8, 
              ref_11.student_id3 as c9, 
              ref_11.student_id3 as c10, 
              ref_11.student_id3 as c11, 
              ref_11.student_id3 as c12, 
              ref_11.student_id2 as c13, 
              ref_11.student_id as c14, 
              ref_11.student_id as c15, 
              ref_11.student_id2 as c16
            from 
              students as ref_11
            where (select xxxxxxxx from students3)
                 LIKE
-- 1763360602
 ref_11.student_id2) as subq_2
        on (subq_2.c13 LIKE
-- 495375861
 (select xxxxxxxx from students3)
              )
      inner join (select  
            ref_13.xxxxxxxx as c0, 
            ref_13.xxxxxxxx as c1, 
            ref_13.xxxxxxxx as c2, 
            ref_12.xxxxxxxx as c3, 
            ref_13.xxxxxxxx as c4, 
            ref_12.xxxxxxxx as c5
          from 
            students3 as ref_12
              inner join students3 as ref_13
              on (100 LIKE
-- 495375861
 ref_13.xxxxxxxx)
          where (select student_id from students)
               >
-- 321869343
 85) as subq_3
      on (subq_2.c9 MOD
-- 575705360
 subq_2.c10)
  where ((subq_2.c2 <=
-- 1336194465
 subq_2.c15) 
      and (subq_2.c13 <>
-- 831099451
 subq_2.c13)) 
    and (subq_2.c12 MOD
-- 575705360
 96)), 

jennifer_3 AS (select  
    subq_4.c0 as c0, 
    subq_4.c1 as c1, 
    subq_4.c1 as c2, 
    subq_4.c0 as c3, 
    subq_4.c1 as c4, 
    subq_4.c2 as c5, 
    (select xxxxxxxx from students3)
       as c6, 
    subq_4.c2 as c7, 
    subq_4.c0 as c8, 
    subq_4.c2 as c9, 
    subq_4.c0 as c10
  from 
    (select  
          ref_14.xxxxxxxx as c0, 
          ref_14.xxxxxxxx as c1, 
          ref_14.xxxxxxxx as c2
        from 
          students3 as ref_14
        where (1<>1)) as subq_4
  where case when (41 >
-- 321869343
 (select student_id from students)
            ) 
        and ((select student_id from students)
             MOD
-- 575705360
 case when 69 LIKE
-- 495375861
 subq_4.c2 then (select student_id from students)
               else (select student_id from students)
               end
            ) then case when subq_4.c2 is not NULL then case when EXISTS (
            select  
                subq_4.c0 as c0, 
                subq_4.c2 as c1, 
                ref_15.xxxxxxxx as c2, 
                subq_4.c2 as c3, 
                ref_15.xxxxxxxx as c4, 
                subq_4.c1 as c5
              from 
                students3 as ref_15
              where (subq_4.c0 LIKE
-- 1917305981
 ref_15.xxxxxxxx) 
                and (95 LIKE
-- 495375861
 subq_4.c2)) then (select student_id from students)
             else (select student_id from students)
             end
           else case when EXISTS (
            select  
                subq_4.c0 as c0, 
                subq_4.c2 as c1, 
                ref_15.xxxxxxxx as c2, 
                subq_4.c2 as c3, 
                ref_15.xxxxxxxx as c4, 
                subq_4.c1 as c5
              from 
                students3 as ref_15
              where (subq_4.c0 LIKE
-- 1917305981
 ref_15.xxxxxxxx) 
                and (95 LIKE
-- 495375861
 subq_4.c2)) then (select student_id from students)
             else (select student_id from students)
             end
           end
         else case when subq_4.c2 is not NULL then case when EXISTS (
            select  
                subq_4.c0 as c0, 
                subq_4.c2 as c1, 
                ref_15.xxxxxxxx as c2, 
                subq_4.c2 as c3, 
                ref_15.xxxxxxxx as c4, 
                subq_4.c1 as c5
              from 
                students3 as ref_15
              where (subq_4.c0 LIKE
-- 1917305981
 ref_15.xxxxxxxx) 
                and (95 LIKE
-- 495375861
 subq_4.c2)) then (select student_id from students)
             else (select student_id from students)
             end
           else case when EXISTS (
            select  
                subq_4.c0 as c0, 
                subq_4.c2 as c1, 
                ref_15.xxxxxxxx as c2, 
                subq_4.c2 as c3, 
                ref_15.xxxxxxxx as c4, 
                subq_4.c1 as c5
              from 
                students3 as ref_15
              where (subq_4.c0 LIKE
-- 1917305981
 ref_15.xxxxxxxx) 
                and (95 LIKE
-- 495375861
 subq_4.c2)) then (select student_id from students)
             else (select student_id from students)
             end
           end
         end
       >=
-- 1731563037
 case when subq_4.c0 LIKE
-- 1917305981
 subq_4.c2 then 63 else 63 end
      ), 

jennifer_4 AS (select  
    subq_5.c4 as c0, 
    (select xxxxxxxx from students3)
       as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_17.xxxxxxxx as c0, 
                  ref_18.student_id as c1, 
                  (select xxxxxxxx from students3)
                     as c2, 
                  ref_17.xxxxxxxx as c3, 
                  ref_18.student_id2 as c4, 
                  ref_17.xxxxxxxx as c5, 
                  ref_17.xxxxxxxx as c6, 
                  ref_18.student_id as c7, 
                  ref_17.xxxxxxxx as c8, 
                  ref_17.xxxxxxxx as c9, 
                  ref_17.xxxxxxxx as c10, 
                  ref_17.xxxxxxxx as c11
                from 
                  students as ref_18
                where (ref_18.student_id3 =
-- 1468519716
 ref_18.student_id2) 
                  and (ref_17.xxxxxxxx LIKE
-- 1917305981
 ref_17.xxxxxxxx)) then 52 else 52 end
             as c0, 
          ref_17.xxxxxxxx as c1, 
          ref_17.xxxxxxxx as c2, 
          ref_17.xxxxxxxx as c3, 
          ref_17.xxxxxxxx as c4, 
          ref_17.xxxxxxxx as c5, 
          ref_17.xxxxxxxx as c6, 
          ref_17.xxxxxxxx as c7, 
          (select xxxxxxxx from students3)
             as c8, 
          ref_17.xxxxxxxx as c9, 
          ref_17.xxxxxxxx as c10, 
          (select xxxxxxxx from students3)
             as c11
        from 
          students3 as ref_17
        where EXISTS (
          select  
              ref_19.student_id2 as c0, 
              ref_17.xxxxxxxx as c1, 
              ref_19.student_id3 as c2, 
              ref_17.xxxxxxxx as c3
            from 
              students as ref_19
            where ref_19.student_id >
-- 321869343
 46)) as subq_5
  where ((25 is not NULL) 
      and (subq_5.c0 <=
-- 1336194465
 subq_5.c0)) 
    or (subq_5.c0 LIKE
-- 495375861
 subq_5.c8))
select  
    subq_6.c5 as c0, 
    subq_6.c3 as c1, 
    subq_6.c4 as c2, 
    subq_6.c8 as c3, 
    subq_6.c11 as c4
  from 
    (select  
          ref_22.c0 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_20.c0 as c2, 
          ref_22.c1 as c3, 
          ref_20.c0 as c4, 
          ref_20.c0 as c5, 
          ref_22.c1 as c6, 
          ref_22.c1 as c7, 
          ref_20.c0 as c8, 
          ref_21.c2 as c9, 
          ref_22.c1 as c10, 
          ref_21.c1 as c11, 
          ref_21.c0 as c12
        from 
          jennifer_2 as ref_20
              right join jennifer_0 as ref_21
              on ((ref_21.c3 >
-- 321869343
 ref_21.c3) 
                  or (ref_21.c0 !=
-- 1244453596
 ref_21.c0))
            left join jennifer_4 as ref_22
            on ((1=1))
        where (select student_id from students)
             =
-- 1468519716
 ref_21.c0) as subq_6
  where (case when subq_6.c8 is not NULL then 7 else 7 end
         !=
-- 1244453596
 subq_6.c9) 
    and (((subq_6.c9 is not NULL) 
        or (subq_6.c12 MOD
-- 575705360
 subq_6.c9)) 
      and ((1<>1)))
