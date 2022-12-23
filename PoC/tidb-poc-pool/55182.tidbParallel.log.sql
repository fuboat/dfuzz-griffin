WITH 
jennifer_0 AS (select  
    subq_1.c3 as c0, 
    subq_1.c3 as c1, 
    subq_1.c3 as c2, 
    subq_1.c1 as c3, 
    TIMESTAMP
-- 863689917
(
      subq_1.c1) as c4, 
    subq_1.c1 as c5, 
    90 as c6, 
    subq_1.c1 as c7, 
    case when (((1=1)) 
          or (subq_1.c1 <=
-- 17170620
 subq_1.c2)) 
        and (subq_1.c3 |
-- 227068632
 subq_1.c1) then subq_1.c1 else subq_1.c1 end
       as c8, 
    subq_1.c3 as c9, 
    subq_1.c3 as c10, 
    subq_1.c0 as c11
  from 
    (select  
          subq_0.c0 as c0, 
          subq_0.c10 as c1, 
          subq_0.c5 as c2, 
          subq_0.c5 as c3
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                (select ttt from students3)
                   as c1, 
                ref_0.student_id4 as c2, 
                ref_0.student_id4 as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.student_id4 as c5, 
                ref_0.student_id4 as c6, 
                ref_0.ttt as c7, 
                ref_0.ttt as c8, 
                ref_0.student_id4 as c9, 
                ref_0.ttt as c10
              from 
                students3 as ref_0
              where (((ref_0.ttt is not NULL) 
                    or (ref_0.student_id4 =
-- 738919447
 ref_0.xxxxxxxx)) 
                  or (ref_0.xxxxxxxx >
-- 1702750723
 ref_0.xxxxxxxx)) 
                or (ref_0.ttt is NULL)) as subq_0
        where subq_0.c4 LIKE
-- 1392042210
 subq_0.c10) as subq_1
  where case when (subq_1.c0 *
-- 546500941
 subq_1.c2) 
        or (subq_1.c3 ||
-- 420982066
 subq_1.c0) then subq_1.c2 else subq_1.c2 end
       *
-- 914576914
 subq_1.c0), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    nullif(MAKE_SET
-- 844198918
(
        (select ttt from students3)
          ,
        (select xxxxxxxx from students3)
          ),
      (select xxxxxxxx from students3)
        ) as c9, 
    subq_2.c0 as c10, 
    subq_2.c0 as c11, 
    subq_2.c0 as c12, 
    subq_2.c0 as c13, 
    subq_2.c0 as c14, 
    subq_2.c0 as c15
  from 
    (select  
          ref_3.student_id3 as c0
        from 
          students as ref_1
            left join students as ref_2
                left join students as ref_3
                on (ref_2.student_id /
-- 1498664542
 (select xxxxxxxx from students3)
                      )
              left join students3 as ref_4
              on ((((1=1)) 
                    or (ref_4.ttt LIKE
-- 1682613748
 ref_4.student_id4)) 
                  and ((1=1)))
            on ((ref_1.student_id is not NULL) 
                or (((ref_4.xxxxxxxx <=
-- 1502023415
 ref_4.ttt) 
                    and (null LIKE
-- 91464932
 ref_4.ttt)) 
                  and (ref_4.student_id4 is NULL)))
        where ref_3.student_id3 is NULL) as subq_2
  where null &
-- 1945493634
 case when coalesce((select xxxxxxxx from students3)
            ,
          null) &&
-- 1589221326
 10 then coalesce(null,
        encode
-- 1245690016
(
          JSON_MERGE
-- 1560063084
(
            subq_2.c0,
            subq_2.c0),
          (select ttt from students3)
            )) else coalesce(null,
        encode
-- 1245690016
(
          JSON_MERGE
-- 1560063084
(
            subq_2.c0,
            subq_2.c0),
          (select ttt from students3)
            )) end
      ), 

jennifer_2 AS (select  
    case when INET6_ATON
-- 1945860548
(
          subq_3.c1) is not NULL then subq_3.c2 else subq_3.c2 end
       as c0, 
    subq_3.c1 as c1, 
    subq_3.c1 as c2, 
    subq_3.c1 as c3, 
    subq_3.c1 as c4, 
    subq_3.c2 as c5, 
    subq_3.c2 as c6, 
    (select student_id2 from students)
       as c7, 
    subq_3.c1 as c8, 
    subq_3.c0 as c9, 
    subq_3.c1 as c10, 
    28 as c11
  from 
    (select  
          ref_5.student_id2 as c0, 
          (select ttt from students3)
             as c1, 
          ref_7.student_id3 as c2
        from 
          students as ref_5
              left join students3 as ref_6
              on ((select student_id from students)
                     !=
-- 522665740
 ref_6.ttt)
            right join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id2 = ref_8.student_id )
            on (ref_5.student_id3 is not NULL)
        where ref_6.student_id4 /
-- 1498664542
 ref_6.xxxxxxxx) as subq_3
  where subq_3.c0 &
-- 376358898
 (select xxxxxxxx from students3)
      ), 

jennifer_3 AS (select  
    ref_9.student_id3 as c0
  from 
    students as ref_9
          right join students as ref_10
          on (ref_9.student_id2 = ref_10.student_id )
        right join students3 as ref_11
        on (ref_9.student_id is not NULL)
      inner join (select  
            ref_12.student_id3 as c0
          from 
            students as ref_12
          where ((select ttt from students3)
                 OR
-- 236300691
 (select xxxxxxxx from students3)
                ) 
            and (ref_12.student_id2 MOD
-- 1287483036
 51)) as subq_4
      on ((1<>1))
  where ref_11.xxxxxxxx %
-- 645202512
 case when ref_11.xxxxxxxx =
-- 346890982
 ref_11.xxxxxxxx then ref_11.ttt else ref_11.ttt end
      ), 

jennifer_4 AS (select  
    subq_5.c0 as c0, 
    subq_5.c0 as c1
  from 
    (select  
          ref_13.student_id3 as c0
        from 
          students as ref_13
        where (select xxxxxxxx from students3)
             <=
-- 1502023415
 null) as subq_5
  where ((subq_5.c0 is not NULL) 
      or ((1<>1))) 
    or (ATAN
-- 1326326173
(
        null,
        subq_5.c0) |
-- 292594697
 SUBDATE
-- 11775386
(
        null,
        subq_5.c0)))
select  
    ref_15.c0 as c0
  from 
    students3 as ref_14
          right join jennifer_3 as ref_15
          on (ref_14.ttt XOR
-- 1117667944
 ref_14.ttt)
        inner join jennifer_4 as ref_16
        on (ref_14.student_id4 is not NULL)
      left join students3 as ref_17
      on (ref_16.c1 MOD
-- 697661741
 ref_14.xxxxxxxx)
  where ref_14.student_id4 >=
-- 1987563924
 case when (ref_17.ttt &
-- 1284218236
 ref_17.ttt) 
        and (EXISTS (
          select  
              ref_14.ttt as c0, 
              ref_15.c0 as c1, 
              ref_15.c0 as c2, 
              ref_14.ttt as c3, 
              ref_16.c1 as c4
            from 
              jennifer_3 as ref_18
            where (1=1))) then VALUES
-- 578791138
(
        ref_17.xxxxxxxx) else VALUES
-- 578791138
(
        ref_17.xxxxxxxx) end
      
